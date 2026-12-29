import collections,sys
def load(p):
    d=collections.defaultdict(list); q={}
    for l in open(p,encoding='utf-8'):
        c=l.rstrip('\n').split('\t')
        if len(c)<4 or not c[0].isdigit(): continue
        q[int(c[0])]=c[1]
        if c[2]=='N': d[int(c[0])].append(('N',c[3])); continue
        d[int(c[0])].append((c[3],c[4] if len(c)>4 else ''))
    return d,q
a,q=load(sys.argv[1]); b,_=load(sys.argv[2])
ch=[i for i in sorted(q) if a[i]!=b[i]]
print('changed',len(ch),'of',len(q))
for i in ch:
    print('###',i,q[i])
    print('  A:',' | '.join(f'{t} {r}' for t,r in a[i][:5]))
    print('  B:',' | '.join(f'{t} {r}' for t,r in b[i][:5]))
