import sys,collections
def load(p):
    d=collections.OrderedDict()
    for l in open(p,encoding='utf8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        i,q,k=f[0],f[1],f[2]
        if k=='N': continue
        d.setdefault(q,[]).append((k,f[3],f[4] if len(f)>4 else '',f[5] if len(f)>5 else ''))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
ch=0; top1=0
for q in a:
    ra=[(t,r,i) for k,t,r,i in a[q]]; rb=[(t,r,i) for k,t,r,i in b.get(q,[])]
    if ra!=rb:
        ch+=1
        if ra[:1]!=rb[:1]: top1+=1
        print('Q',q)
        print('  base   :',' | '.join(f"{t} {r}" for t,r,i in ra[:6]))
        print('  patched:',' | '.join(f"{t} {r}" for t,r,i in rb[:6]))
print(f"queries {len(a)} changed(top8) {ch} top1-changed {top1}",file=sys.stderr)
