import collections,sys
Q=[q for q in open(sys.argv[1],encoding='utf8').read().split('\n') if q.strip()]
rosh=set(open(sys.argv[2],encoding='utf8').read().split('\n'))
def load(p):
    d={}
    for l in open(p,encoding='utf8'):
        f=l.rstrip('\n').split('\t')+['','','']
        if not f[0].isdigit() or int(f[0])>=len(Q) or Q[int(f[0])]!=f[1] or f[2]=='N': continue
        d.setdefault(f[1],[])
        if f[3]!='(none)' and f[2].isdigit() and f[2]!='0': d[f[1]].append((f[3],f[4],f[5]))
    return d
I={'2044','2045','2047','2046','2032','2035'}
a=load(sys.argv[3]);b=load(sys.argv[4]);c=collections.Counter();lost=[];odd=[]
for q in Q:
    ra,rb=a[q],b[q]
    if ra==rb: continue
    c['changed']+=1; c['changed, not in rosh list']+= q not in rosh
    if rb and rb[0][2] in I and not(ra and ra[0][2]==rb[0][2]): c['top1 now the Rosh of that tractate']+=1
    elif not rb: c['now none']+=1; lost.append(q)
    elif ra and ra[0]==rb[0]:
        c['top1 same, lower rows differ']+=1
        gone={x[2] for x in set(ra)-set(rb)}&I
        if gone: odd.append((q,'rosh dropped from top8',gone))
    else: c['top1 other change']+=1; odd.append((q,ra[:1],rb[:1]))
print(len(Q),'queries',dict(c))
print('now none:',' ; '.join(lost))
for o in odd: print('CHECK',o)
