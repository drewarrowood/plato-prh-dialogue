#!/usr/bin/env python3
"""Render the bilingual and English-only editions as standalone, styled HTML."""
import re, sys, html, subprocess, unicodedata

SRC = sys.argv[1]      # markdown
OUT = sys.argv[2]      # html
MODE = sys.argv[3]     # 'bilingual' or 'english'
OTHER = sys.argv[4]    # link to the other edition
PDF = sys.argv[5]      # link to pdf

G = re.compile(r'[\u0370-\u03ff\u1f00-\u1fff]')

def slug(text, used):
    t = re.sub(r'<[^>]+>', '', text)
    t = html.unescape(t).lower()
    t = re.sub(r'[^\w\s\-]', '', t, flags=re.U)
    t = re.sub(r'\s+', '-', t.strip())
    base = t or 'section'
    s, n = base, 2
    while s in used:
        s = f'{base}-{n}'; n += 1
    used.add(s)
    return s

md = open(SRC, encoding='utf-8').read()
# Separate horizontal rules glued to the following heading, which pandoc would
# otherwise read as the start of a multiline table. Done outside code fences only.
_out, _inl = [], False
_lines = md.split('\n')
for _i, _l in enumerate(_lines):
    if _l.startswith('```'):
        _inl = not _inl
    _out.append(_l)
    if (not _inl and _l.strip() == '---' and _i + 1 < len(_lines) and _lines[_i + 1].strip()
            and not _lines[_i + 1].startswith('```')):
        _out.append('')
md = '\n'.join(_out)
body = subprocess.run(['pandoc', '-f', 'markdown-yaml_metadata_block-auto_identifiers', '-t', 'html5', '--no-highlight'],
                      input=md, capture_output=True, text=True, check=True).stdout

# classify paragraphs / lists
def classify(m):
    tag, attrs, inner = m.group(1), m.group(2), m.group(3)
    text = html.unescape(re.sub(r'<[^>]+>', '', inner))
    g = len(G.findall(text)); e = len(re.findall(r'[A-Za-z]+', text))
    lab = re.match(r'\s*([^\n]{1,30}?)\.', text)
    cls = None
    if text.strip() == 'English.':
        return ''
    if g > e:
        cls = 'greek'
    elif MODE == 'bilingual' and text.lstrip().startswith(('**',)) :
        cls = 'english'
    else:
        cls = 'english' if MODE == 'bilingual' and e else 'prose'
    if MODE == 'bilingual' and cls == 'english' and not re.match(r'^\s*(XENOCRATES|SPEUSIPPUS|XEN|SP|THEAETETUS|ARCHYTAS|STRANGER|AR|STR|THE)\.', text):
        cls = 'prose'
    return f'<{tag}{attrs} class="{cls}">{inner}</{tag}>'

body = re.sub(r'<(p|ul|ol)((?:\s[^>]*)?)>(.*?)</\1>', classify, body, flags=re.S)
body = body.replace('<pre class="lean">', '<pre class="lean-block">')

# headings: ids + toc
used = set(); toc = []
def head(m):
    lvl, attrs, inner = int(m.group(1)), m.group(2), m.group(3)
    sid = slug(inner, used)
    text = html.unescape(re.sub(r'<[^>]+>', '', inner))
    if lvl <= 4 and not (lvl == 1 and not toc and MODE == 'english' and 'Archytas' in text):
        toc.append((lvl, sid, inner))
    return f'<h{lvl}{attrs} id="{sid}">{inner}</h{lvl}>'
body = re.sub(r'<h([1-4])([^>]*)>(.*?)</h\1>', head, body, flags=re.S)

# drop the title headings from the TOC (first entries before Persons)
toc = [t for t in toc if not re.search(r'Archytas, or On the Common Likeness|^English translation$|Platonic Representation Hypothesis|^ΑΡΧΥΤΑΣ', html.unescape(re.sub(r'<[^>]+>','',t[2])).strip())]

if MODE == 'bilingual':
    _t = []
    for it in toc:
        txt = lambda x: html.unescape(re.sub(r'<[^>]+>', '', x[2])).strip()
        if it[0] == 4:
            dup = False
            for later in toc[toc.index(it)+1:]:
                if later[0] <= 3:
                    break
                if txt(later) == txt(it):
                    dup = True
                    break
            if dup:
                continue
        _t.append(it)
    toc = _t
toc_html = ['<nav id="toc" aria-label="Table of contents"><div class="toc-title">Contents · Πίναξ</div><ul>']
for lvl, sid, inner in toc:
    toc_html.append(f'<li class="lvl{lvl}"><a href="#{sid}">{inner}</a></li>')
toc_html.append('</ul></nav>')

if MODE == 'bilingual':
    title = 'Archytas, or On the Common Likeness — bilingual edition'
    switch = f'<a href="{OTHER}">English-only edition</a>'
    legend = ('<div class="legend"><span class="sw greek">Ἑλληνιστί — Attic Greek</span>'
              '<span class="sw english">English translation</span><span class="sw lean">Lean 4 proof</span></div>')
else:
    title = 'Archytas, or On the Common Likeness — English translation'
    switch = f'<a href="{OTHER}">Bilingual edition (Attic Greek &amp; English)</a>'
    legend = '<div class="legend"><span class="sw english">English translation</span><span class="sw lean">Lean 4 proof</span></div>'

css = r'''
:root{--ink:#1f1d1a;--muted:#6b645b;--rule:#d9d1c3;--paper:#fbf8f2;--greek-bg:#f4efe4;--greek-bar:#8a6d3b;--eng-bar:#3d5a80;--lean-bg:#f6f7f9;--lean-bar:#5b6770;--accent:#7a1f1f}
*{box-sizing:border-box}
html{scroll-behavior:smooth}
body{margin:0;background:var(--paper);color:var(--ink);font-family:"EB Garamond","Cardo","Noto Serif","Liberation Serif",serif;font-size:18px;line-height:1.62}
.layout{display:grid;grid-template-columns:290px minmax(0,1fr);gap:0;max-width:1320px;margin:0 auto}
#toc{position:sticky;top:0;align-self:start;max-height:100vh;overflow:auto;padding:28px 18px 40px 26px;border-right:1px solid var(--rule);font-size:15px;line-height:1.35}
#toc .toc-title{font-variant:small-caps;letter-spacing:.08em;color:var(--accent);font-size:17px;margin-bottom:10px}
#toc ul{list-style:none;margin:0;padding:0}
#toc li{margin:3px 0}
#toc li.lvl1{margin-top:12px;font-weight:600}
#toc li.lvl2{margin-top:8px}
#toc li.lvl3{padding-left:12px}
#toc li.lvl4{padding-left:26px;font-size:14px;color:var(--muted)}
#toc a{color:inherit;text-decoration:none}
#toc a:hover{color:var(--accent);text-decoration:underline}
main{padding:36px 56px 80px;min-width:0}
.topbar{display:flex;flex-wrap:wrap;gap:14px;align-items:center;justify-content:space-between;border-bottom:1px solid var(--rule);padding-bottom:12px;margin-bottom:26px;font-size:15px}
.topbar a{color:var(--accent)}
.legend{display:flex;gap:10px;flex-wrap:wrap}
.sw{padding:1px 10px;border-radius:3px;font-size:14px}
.sw.greek{background:var(--greek-bg);border-left:3px solid var(--greek-bar)}
.sw.english{border-left:3px solid var(--eng-bar);background:#f1f4f8}
.sw.lean{background:var(--lean-bg);border:1px solid #d5dade;border-left:3px solid var(--lean-bar);font-family:"DejaVu Sans Mono",monospace;font-size:13px}
h1,h2,h3,h4{font-weight:600;line-height:1.25;color:#2a2520}
h1{font-size:2.1em;margin:1.6em 0 .4em;border-bottom:1px solid var(--rule);padding-bottom:.2em}
h1:first-of-type{margin-top:.2em;text-align:center;border:none}
h2{font-size:1.55em;margin:1.4em 0 .4em}
h3{font-size:1.28em;margin:1.5em 0 .5em;color:var(--accent)}
h4{font-size:1.12em;margin:1.3em 0 .4em;font-style:italic}
main > h2:nth-of-type(1), main h2 { }
p{margin:.55em 0}
p.greek{background:var(--greek-bg);border-left:3px solid var(--greek-bar);padding:.35em .9em;border-radius:0 3px 3px 0;font-family:"Cardo","GFS Didot","EB Garamond","Noto Serif",serif}
p.english{border-left:3px solid var(--eng-bar);padding:.2em .9em;margin-left:0}
p.prose{padding:.1em 0}
li.greek{}
strong{font-weight:600}
p.greek strong{font-variant:normal;letter-spacing:.02em}
pre.lean-block, pre:has(code.lean){background:var(--lean-bg);border:1px solid #d5dade;border-left:3px solid var(--lean-bar);border-radius:4px;padding:12px 16px;margin:1em 0 1em 0;overflow:auto;font-size:14px;line-height:1.45}
pre code, code{font-family:"DejaVu Sans Mono","Liberation Mono",monospace}
code{font-size:.86em}
p code, li code{background:#f0ece3;padding:0 .25em;border-radius:3px}
hr{border:none;text-align:center;margin:2em 0}
hr::after{content:"❦";color:var(--greek-bar);font-size:1.1em}
blockquote{margin:1em 2em;color:var(--muted);font-style:italic}
a{color:var(--eng-bar)}
.footer{margin-top:50px;border-top:1px solid var(--rule);padding-top:12px;font-size:14px;color:var(--muted)}
@media (max-width: 900px){.layout{grid-template-columns:1fr}#toc{position:static;max-height:none;border-right:none;border-bottom:1px solid var(--rule)}main{padding:24px 18px 60px}}
@media print{
  body{background:#fff;font-size:10.8pt;line-height:1.45}
  .layout{display:block;max-width:none}
  #toc{position:static;max-height:none;border:none;page-break-after:always;padding:0}
  #toc a{color:inherit}
  .topbar{display:none}
  main{padding:0}
  h1{page-break-before:auto}
  h1#part-i-the-hypothesis-examined-the-six-aporiai, h1#part-ii-the-gymnastic-exercise-the-eight-hypotheses, h1#colophon-and-citation-index,
  h1#μέρος-πρῶτον-part-i-the-hypothesis-examined-the-six-aporiai{page-break-before:always}
  h1,h2,h3,h4{page-break-after:avoid}
  p, li{orphans:3;widows:3}
  pre{white-space:pre-wrap;page-break-inside:avoid}
  p.greek, p.english{page-break-inside:avoid}
  a{color:inherit;text-decoration:none}
}
@page{size:A4;margin:20mm 18mm 22mm 18mm}
'''

doc = f'''<!DOCTYPE html>
<html lang="{'grc' if MODE == 'bilingual' else 'en'}">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>{html.escape(title)}</title>
<meta name="description" content="A Parmenides-length dialogue on the Platonic Representation Hypothesis, in 4th-century BC Attic Greek and English, with Lean 4 proofs.">
<style>{css}</style>
</head>
<body>
<div class="layout">
{''.join(toc_html)}
<main>
<div class="topbar"><div>{switch} · <a href="{PDF}">PDF</a> · <a href="https://github.com/drewarrowood/plato-prh-dialogue">Source on GitHub</a></div>{legend}</div>
{body}
<div class="footer">Written by the working likeness “Plato · 2 of Cups · Love” for Drew Arrowood, 11 December 2026. Greek quotations of Plato are from John Burnet’s Oxford Classical Text (PerseusDL canonical-greekLit).</div>
</main>
</div>
</body>
</html>
'''
open(OUT, 'w', encoding='utf-8').write(doc)
print('wrote', OUT, 'toc entries', len(toc))
