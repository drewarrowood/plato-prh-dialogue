#!/usr/bin/env python3
"""Word counts for the dialogue body (excluding the title block, notes, and colophon),
using the same line classification as count.py."""
import re,sys
G=r'[\u0370-\u03ff\u1f00-\u1fff]+'
fn=sys.argv[1] if len(sys.argv)>1 else 'COMPLETE_DIALOGUE.md'
s=open(fn,encoding='utf-8').read()
start=s.index('# Μέρος πρῶτον') if '# Μέρος πρῶτον' in s else s.index('# Part I')
end=s.index('# Κολοφών') if '# Κολοφών' in s else s.index('# Colophon')
body=s[start:end]
g=e=lt=0; inl=False
for l in body.split('\n'):
    if l.startswith('```'): inl=not inl; continue
    if inl: lt+=len(l.split()); continue
    gt=len(re.findall(G,l)); et=len(re.findall(r'[A-Za-z]+',l))
    if gt>et: g+=gt
    else: e+=et
print(f'{fn} dialogue body: Greek {g}  English {e}  Lean-block tokens {lt}')
