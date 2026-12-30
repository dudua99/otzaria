import collections,sys
def load(p):
    d=collections.OrderedDict(); n={}
    for l in open(p,encoding='utf-8'):
        f=l.rstrip('\n').split('\t')
        if len(f)<4: continue
        q=f[1]; d.setdefault(q,[])
        if f[2]=='N': n[q]=int(f[3]); continue
        if f[2] in('0','-1') or len(f)<5: continue
        d[q].append((f[3],f[4],f[6] if len(f)>6 else '',f[7] if len(f)>7 else ''))
    return d,n
a,na=load(sys.argv[1]); b,nb=load(sys.argv[2])
changed=0; lost=[]; nonA=[]; ordbad=[]; maxA=(0,''); band=collections.Counter(); bandchg=collections.Counter(); posA=collections.Counter()
for q in b:
    ra=[(t,r) for t,r,s,x in a.get(q,[])]; rb=b[q]
    keyb=[(t,r) for t,r,s,x in rb]
    nA=sum(1 for x in rb if x[3]=='A')
    if nA>maxA[0]: maxA=(nA,q)
    dn=na.get(q,0)
    for lo,hi,nm in((19,21,'19-21'),(99,101,'99-101')):
        if lo<=dn<=hi: band[nm]+=1; bandchg[nm]+= (ra!=keyb)
    if ra==keyb: continue
    changed+=1
    l=[r for r in ra if r not in keyb]
    if l: lost.append((q,l))
    add=[x for x in rb if (x[0],x[1]) not in ra]
    na_=[x for x in add if x[3]!='A']
    if na_: nonA.append((q,na_))
    # order of dev rows preserved?
    sub=[r for r in keyb if r in ra]
    if sub!=[r for r in ra if r in keyb]: ordbad.append(q)
    for i,x in enumerate(rb):
        if x[3]=='A': posA['top1' if i==0 else 'top5' if i<5 else 'top20' if i<20 else 'rest']+=1
print('queries',len(b),'changed',changed,'lost-queries',len(lost),'added-nonA-queries',len(nonA),'devorder-broken',len(ordbad))
print('maxA',maxA,'band',dict(band),'band-changed',dict(bandchg),'A positions',dict(posA))
print('N dev max',max(na.values()),'N br max',max(nb.values()), 'N>100 br',[(q,nb[q]) for q in nb if nb[q]>100][:10])
for q,l in lost: print('LOST',q,l[:3])
for q,l in nonA[:20]: print('NONA',q,l[:3])
for q in ordbad[:20]: print('ORD',q)
