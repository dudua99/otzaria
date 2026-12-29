import sys,collections
def load(p):
    d=collections.OrderedDict(); n={}
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        if f[2]=='N': n[f[1]]=int(f[3]); continue
        if f[2]=='0': d[f[1]]=[]; continue
        d.setdefault(f[1],[]).append(tuple(f[3:7]))
    return d,n
b,nb=load(sys.argv[1]); a,na=load(sys.argv[2])
ch=[q for q in b if b[q]!=a[q]]
ne=[q for q in ch if b[q]]
lost=[q for q in ne if not set(b[q])<=set(a[q])]
top=[q for q in ne if a[q][0]!=b[q][0]]
noal=[q for q in ch if ' על ' not in f' {q} ']
print('changed',len(ch),'nonempty-before',len(ne),'top1 changed',len(top),'lost a before-row (top8)',len(lost),'changed without על',len(noal))
for q in top: print('TOP',q,'|',b[q][0][:2],'->',a[q][0][:2])
for q in lost: print('LOST',q, [x[1] for x in set(b[q])-set(a[q])][:3], 'nb',nb[q],'na',na[q])
for q in noal: print('NOAL',q)
print('=== books lost entirely (by bookId) among top8, with full counts')
bl=0
for q in ne:
    bb={x[2] for x in b[q]}; ab={x[2] for x in a[q]}
    gone=bb-ab
    if gone:
        bl+=1
        print('BOOKLOST',q,'|',[x[0] for x in b[q] if x[2] in gone][:2],'| nb',nb[q],'na',na[q])
print('queries losing a book from top8:',bl)
import re
hosts=collections.Counter(); pre=collections.Counter()
for q in ch:
    for x in set(a[q])-set(b[q]):
        hosts[re.sub(r' על .*',' על …',x[0])]+=1
print('=== host prefixes of added rows', hosts.most_common(30))
print('=== empty->nonempty', len([q for q in ch if not b[q]]), 'nonempty->empty', len([q for q in ch if not a[q]]))
