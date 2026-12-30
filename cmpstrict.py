import collections,sys
def load(p):
    d=collections.OrderedDict()
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<5 or f[2] in('N','-1'): continue
        d.setdefault(f[1],[])
        if f[2]!='0' and (f[3],f[4]) not in d[f[1]]: d[f[1]].append((f[3],f[4]))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2]); s=load(sys.argv[3])
bad=0; changed=0; addrows=0; dropped=[]
for q in b:
    ra=a.get(q,[]); rb=b[q]
    if ra==rb: continue
    changed+=1
    add=[r for r in rb if r not in ra]; lost=[r for r in ra if r not in rb]
    if lost: dropped.append((q,lost[:2]))
    addrows+=len(add)
    t=q.split(); allowed=set()
    for i,x in enumerate(t):
        if x in('תשובה','שאלה'): allowed|=set(s.get(' '.join(t[:i]+['סימן']+t[i+1:]),[]))
    x=[r for r in add if r not in allowed]
    if x: bad+=1; print('BAD',q,x[:3])
print('queries',len(b),'changed',changed,'added rows',addrows,'bad',bad,'with dropped rows',len(dropped))
for d in dropped: print('DROP',d)
