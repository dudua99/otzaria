import collections,re
def load(p,top=8):
  d={}
  for l in open(p):
    f=l.rstrip('\n').split('\t')
    if len(f)<4 or f[2]=='N': continue
    d.setdefault(f[1],[]).append((f[3],f[4]) if f[3] not in ('(none)','ERROR') and len(f)>4 else None)
  return {q:[x for x in v if x] for q,v in d.items()}
dev=load('out_dev.tsv'); qa=load('out_qa.tsv')
fam={}
for l in open('fam_all.tsv'):
  f,q=l.rstrip('\n').split('\t',1); fam[q]=f
ch=[q for q in dev if dev[q]!=qa.get(q)]
noal=[q for q in ch if not re.search(r'(^| )על( |$)',q)]
print('changed',len(ch),'without al',len(noal)); [print('  NOAL',q) for q in noal]
def strip_al(q):
  # remove the al that is directly before host subject; try all al positions
  w=q.split(); outs=[]
  for i,x in enumerate(w):
    if x=='על': outs.append(' '.join(w[:i]+w[i+1:]))
  return outs
stat=collections.Counter(); rest=[]
for q in ch:
  b=qa.get(q,[]); a=dev[q]
  variants=strip_al(q)
  same=any(v in dev and set(dev[v])==set(b) for v in variants)
  sub=any(v in dev and set(b)<=set(dev[v])|set(a) for v in variants)
  lost=[x for x in a if x not in b]
  k=('was-empty' if not a else 'had-results')+('|=noal' if same else ('|subset-noal+dev' if sub else '|other'))+('|LOST' if lost else '')
  stat[k]+=1
  if not same: rest.append((k,q,a,b,[dev.get(v) for v in variants]))
for k,v in sorted(stat.items()): print(k,v)
with open('rest.txt','w') as o:
  for k,q,a,b,nv in rest:
    o.write(f'== {k} | {fam.get(q)} | {q}\n  dev: {[x[1] for x in a]}\n  qa : {[x[1] for x in b]}\n  dev-noal: {[[x[1] for x in (y or [])] for y in nv]}\n')
