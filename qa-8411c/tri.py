import collections,sys
def load(p):
    d=collections.defaultdict(list); q={}
    for l in open(p,encoding='utf-8'):
        c=l.rstrip('\n').split('\t')
        if len(c)<4 or not c[0].isdigit(): continue
        q[int(c[0])]=c[1]
        if c[2]=='N': continue
        d[int(c[0])].append((c[3],c[4] if len(c)>4 else ''))
    return d,q
dv,q=load('b_dev.tsv'); o,_=load('b_old.tsv'); n,_=load(sys.argv[1])
k=0
for i in sorted(q):
    if o[i]!=n[i]:
        k+=1
        print('###',q[i]);
        for nm,x in (('dev',dv),('old',o),('new',n)): print('  ',nm,' | '.join(f'{t} {r}' for t,r in x[i][:4]) or '(none)', '' if nm!='new' else ('== dev' if n[i]==dv[i] else ''))
print('changed old->new',k)
