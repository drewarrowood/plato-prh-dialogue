import re,sys
G=r'[\u0370-\u03ff\u1f00-\u1fff]+'
for fn in sys.argv[1:]:
    s=open(fn).read(); g=e=lt=0; inl=False
    for l in s.split('\n'):
        if l.startswith('```'): inl=not inl; continue
        if inl: lt+=len(l.split()); continue
        gt=len(re.findall(G,l)); et=len(re.findall(r'[A-Za-z]+',l))
        if gt>et: g+=gt
        else: e+=et
    print(f'{fn}: Greek {g}  English {e}  Lean-block tokens {lt}')
