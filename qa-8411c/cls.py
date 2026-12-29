import collections,sys
def load(p):
    d=collections.defaultdict(list); q={}
    for l in open(p,encoding='utf-8'):
        c=l.rstrip('\n').split('\t')
        if len(c)<4 or not c[0].isdigit(): continue
        q[int(c[0])]=c[1]
        if c[2] in ('N','0'): continue
        d[int(c[0])].append((c[3],c[4] if len(c)>4 else '',c[7] if len(c)>7 else ''))
    return d,q
dv,q=load(sys.argv[1]); n,_=load(sys.argv[2])
mine=set(l.strip() for l in open('all2.txt',encoding='utf-8'))
c=collections.Counter(); out=collections.defaultdict(list)
for i in sorted(q):
    if dv[i]==n[i]: continue
    src='mine' if q[i] in mine else 'author'
    k=('devnone' if not dv[i] else 'devsome')+'/'+('none' if not n[i] else 'some')
    c[(src,k)]+=1; out[(src,k)].append(i)
print(sorted(c.items()))
for key in [('mine','devsome/none'),('author','devsome/none')]:
    print('=====',key)
    for i in out[key][:50]:
        print('###',q[i],'| dev:',' | '.join(f'{t} {r}' for t,r,_ in dv[i][:3]))
