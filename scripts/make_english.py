#!/usr/bin/env python3
"""Build ENGLISH_TRANSLATION.md from COMPLETE_DIALOGUE.md.

Removes the interleaved Attic Greek prose; keeps headings (their English side), the English
dialogue, the Lean blocks (each placed after the English rendering of the Greek speech that
precedes it in the bilingual text), notes, and the colophon (whose citation index keeps the
Greek quotations it lists)."""
import re, sys
src = sys.argv[1] if len(sys.argv) > 1 else 'COMPLETE_DIALOGUE.md'
dst = sys.argv[2] if len(sys.argv) > 2 else 'ENGLISH_TRANSLATION.md'
L = open(src, encoding='utf-8').read().split('\n')
G = re.compile(r'[\u0370-\u03ff\u1f00-\u1fff]')

def is_greek(t):
    return len(G.findall(t)) > len(re.findall(r'[A-Za-z]+', t))

# Separate headings / rules glued to neighbours without a blank line.
L2, inl = [], False
for l in L:
    if (L2 and not inl and l.strip() and L2[-1].strip()
            and (l.startswith('#') or l.strip() == '---' or L2[-1].startswith('#') or L2[-1].strip() == '---')):
        L2.append('')
    if l.startswith('```'):
        inl = not inl
    L2.append(l)
L = L2

blocks, cur, inl = [], [], False
for l in L:
    if l.startswith('```'):
        if not inl:
            if cur: blocks.append(cur); cur = []
            inl = True; cur = [l]
        else:
            cur.append(l); blocks.append(cur); cur = []; inl = False
        continue
    if inl:
        cur.append(l); continue
    if not l.strip():
        if cur: blocks.append(cur); cur = []
        continue
    cur.append(l)
if cur: blocks.append(cur)

items = []
for b in blocks:
    t = '\n'.join(b)
    if b[0].startswith('```'): k = 'LEAN'
    elif t.strip() == '**English.**': k = 'MARK'
    elif b[0].startswith('#'): k = 'H'
    elif t.strip() == '---': k = 'HR'
    elif 'To be written in Phase 2' in t: k = 'DROP'   # stale drafting note left in the Greek half
    else:
        m = re.match(r'\*\*([^*]+)\*\*', t)
        if m and t.startswith('**') and G.search(m.group(1)): k = 'G'      # Greek speaker label
        elif m and t.startswith('**') and re.search(r'[A-Za-z]', m.group(1)): k = 'E'  # English speaker label
        elif is_greek(t): k = 'G'
        else: k = 'E'
    items.append((k, t))

def speaker(t):
    m = re.match(r'\*\*([^*]+?)\.?\*\*', t)
    return m.group(1) if m else None

def english_heading(h):
    if h.startswith('# Κολοφών'):
        return '# Colophon and Citation Index'
    if ' — ' in h and G.search(h.split(' — ')[0]):
        hashes, rest = h.split(' ', 1)
        return hashes + ' ' + rest.split(' — ', 1)[1]
    return h

def is_title(t):
    return t.startswith('# ΑΡΧΥΤΑΣ') or t.startswith('## *Archytas') or t.startswith('### A dialogue after')

n = len(items)
def next_speech_lang(i):
    """Language of the next speech paragraph after index i (skipping headings, rules, lean)."""
    for k, t in items[i+1:]:
        if k in ('G', 'E') and t.startswith('**'):
            return k
        if k == 'MARK':
            return 'MARK'
    return None

out = []
in_index_A = False
greek_half = False
gturn = 0
eturn = 0
pend = []          # (greek turn index, lean text) awaiting placement in the English half
english_half = False

def place_ready():
    global pend
    ready = [lt for pos, lt in pend if pos <= eturn]
    pend = [(pos, lt) for pos, lt in pend if pos > eturn]
    out.extend(ready)

def place_all():
    global pend
    for pos, lt in pend:
        out.append(lt)
    pend = []

for i, (k, t) in enumerate(items):
    if k == 'DROP':
        continue
    if k == 'MARK':
        greek_half = False
        english_half = True
        eturn = 0
        continue
    if k == 'H':
        if is_title(t):
            continue
        h = english_heading(t)
        if h.startswith('## A. Greek quotations'):
            in_index_A = True
        elif h.startswith('## B.'):
            in_index_A = False
        if greek_half and t.startswith('####'):
            continue          # Greek-half subsection heading; repeated in the English half
        out.append(h)
        continue
    if k == 'HR':
        out.append(t)
        continue
    if k == 'G':
        if in_index_A:
            out.append(t)
            continue
        if not greek_half:
            # a new Greek half begins
            if english_half:
                place_all()
            english_half = False
            greek_half = True
            gturn = 0
        if t.startswith('**'):
            gturn += 1
        continue
    if k == 'LEAN':
        if greek_half:
            pend.append((gturn, t))
        else:
            out.append(t)
        continue
    if k == 'E':
        if greek_half:
            # English note inside a Greek half (e.g. the Part II introduction): keep it
            out.append(t)
            continue
        out.append(t)
        if english_half and t.startswith('**'):
            eturn += 1
            place_ready()
        continue
place_all()

flat = list(out)
cleaned = []
for j, o in enumerate(flat):
    if o.startswith('#'):
        dup = False
        for x in flat[j+1:]:
            if x.startswith('#'):
                if x == o:
                    dup = True
                    break
                continue
            if x.startswith('```'):
                continue
            if re.match(r'\*\*[^*]+\.\*\*', x):
                break
        if dup:
            continue
        # a Greek-half heading left stranded directly before the English-half heading
        nxt = next((x for x in flat[j+1:] if x.strip() and x != '---'), None)
        if nxt is not None and nxt.startswith('#') and o in flat[j+1:]:
            continue
    cleaned.append(o)
body = '\n\n'.join(cleaned)
body = re.sub(r'(---\n\n)+---\n', '---\n', body)
title = ('# *Archytas, or On the Common Likeness*\n'
         '## English translation\n'
         '### A dialogue after the manner of Plato\'s *Parmenides*, on the "Platonic Representation Hypothesis"\n\n'
         '*English-only reading edition, extracted faithfully from the bilingual `COMPLETE_DIALOGUE.md` '
         '(Attic Greek first, plain modern English beneath each section). The interleaved Attic Greek prose is omitted here; '
         'the Greek quotations of Plato that the English itself cites in «…», and the Greek quotations listed in the '
         'citation index, are kept as they stand.*\n')
body = body.replace('Attic Greek first, plain modern English beneath each section.*', 'English translation only.*')
open(dst, 'w', encoding='utf-8').write(title + '\n' + body.lstrip('\n') + '\n')
print('wrote', dst)
