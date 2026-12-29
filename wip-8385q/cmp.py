import sys,collections
def load(p):
  d=collections.OrderedDict()
  for l in open(p):
    f=l.rstrip('\n').split('\t')
    if len(f)<4: continue
    i,q,k=f[0],f[1],f[2]
    if k=='N': continue
    d.setdefault(q,[]).append(tuple(f[3:]))
  return d
a=load(sys.argv[1]); b=load(sys.argv[2])
fam={}
for l in open(sys.argv[3]):
  f,q=l.rstrip('\n').split('\t',1); fam[q]=f
ch=[q for q in a if a[q]!=b.get(q)]
print('queries',len(a),'changed',len(ch))
c=collections.Counter(fam.get(q,'?') for q in ch); print(c)
wasempty=sum(1 for q in ch if a[q][0][0]=='(none)'); print('was empty',wasempty)
with open(sys.argv[4],'w') as o:
  for q in ch:
    o.write(f"{fam.get(q)}\t{q}\tBEFORE={a[q][0][0]}\tAFTER={' | '.join(x[0]+' #'+x[3] for x in b[q])}\n")
