import re,glob,sys,os,unicodedata
def norm(t):
    t=unicodedata.normalize('NFC',t)
    t=re.sub(r'\[\[[^\]]*\]\]','',t)
    t=re.sub("[ʼ’᾽']","'",t)
    t=re.sub(r'[,.;·:!?—\-()\u0387\u037e]',' ',t)
    return re.sub(r'\s+',' ',t).strip()
# Burnet OCT Greek, flattened Stephanus text (PerseusDL canonical-greekLit).
# Override the location with the PLATO_FLAT environment variable.
FLAT=os.environ.get('PLATO_FLAT','/workspace/aristotle-sources/plato/flat')
files=glob.glob(os.path.join(FLAT,'*.txt'))
if not files:
    sys.exit(f'No Burnet flat texts found in {FLAT}; set PLATO_FLAT to the directory holding them.')
corpus=norm(' '.join(open(f).read() for f in files))
for fn in sys.argv[1:]:
    s=open(fn).read(); ok=bad=0
    for q in re.findall(r'«([^»]*)»',s):
        if not re.search(r'[\u0370-\u03ff\u1f00-\u1fff]',q): continue
        for part in re.split(r'\.\.\.|…',q):
            p=norm(part)
            if not p: continue
            if p in corpus: ok+=1
            else: bad+=1; print('MISS',fn,p[:90])
    print(fn,'pieces ok',ok,'miss',bad)
