import sys,collections
def load(p):
    d=collections.OrderedDict()
    for line in open(p,encoding='utf-8'):
        f=line.rstrip('\n').split('\t')
        if len(f)<7 or f[2] in('N','0','-1'): 
            if len(f)>2 and f[2] in('0','N'): d.setdefault(f[1],[])
            continue
        d.setdefault(f[1],[]).append((f[3],f[4]))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
bad=collections.OrderedDict(); nosim=0; ok=0
for q in b:
    ra=a.get(q,[]); rb=b[q]
    if ra==rb: continue
    add=[r for r in rb if r not in ra]
    if not add: continue
    toks=q.split()
    # all variants replacing each responsa word by סימן
    vs=[' '.join(toks[:i]+['סימן']+toks[i+1:]) for i,t in enumerate(toks) if t in('תשובה','שאלה')]
    sim=[v for v in vs if v in a]
    if not sim: nosim+=1; continue
    allowed=set(r for v in sim for r in a[v])
    x=[r for r in add if r not in allowed]
    if x: bad[q]=x
    else: ok+=1
print('added ok(=siman on dev)',ok,'no siman variant',nosim,'bad',len(bad))
for q,x in bad.items(): print(q,'=>',x[:4])
