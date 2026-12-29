import sys, collections
def load(p):
    d=collections.OrderedDict(); n={}
    for line in open(p, encoding='utf-8'):
        f=line.rstrip('\n').split('\t')
        if len(f)<4: continue
        i,q,k=f[0],f[1],f[2]
        d.setdefault((int(i),q),[])
        if k=='N': n[(int(i),q)]=int(f[4]) if f[4].isdigit() else 0; continue
        if k in('0','-1'): continue
        d[(int(i),q)].append((f[3],f[4]))
    return d,n
a,na=load(sys.argv[1]); b,nb=load(sys.argv[2])
nq=int(sys.argv[3]) if len(sys.argv)>3 else 10**9
same=diff=0; out=[]
cats=collections.Counter()
for key in a:
    ra,rb=a[key],b.get(key,[])
    if ra==rb: same+=1; continue
    diff+=1
    q=key[1]; toks=q.split()
    resp=any(t in('תשובה','שאלה') for t in toks)
    add=[r for r in rb if r not in ra]; rem=[r for r in ra if r not in rb]
    kind=('responsa-word' if resp else 'other')+('/added' if add else '')+('/removed' if rem else '')+('/reordered' if not add and not rem else '')
    cats[kind]+=1
    out.append(f'{key[0]}\t{q}\t{kind}\n  + '+'\n  + '.join(f'{t} | {r}' for t,r in add[:6])+'\n  - '+'\n  - '.join(f'{t} | {r}' for t,r in rem[:6]))
print('queries',len(a),'identical',same,'changed',diff, dict(cats))
import statistics
ta=[v for k,v in na.items()]; tb=[v for k,v in nb.items()]
print('median us dev',statistics.median(ta),'branch',statistics.median(tb))
open(sys.argv[4] if len(sys.argv)>4 else '/dev/stdout','w').write('\n'.join(out)+'\n')
