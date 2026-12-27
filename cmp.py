import sys, collections
def load(p):
  R=collections.OrderedDict(); T={}
  for line in open(p, encoding='utf-8'):
    f=line.rstrip('\n').split('\t')+['']*7
    if len(f)<11 or not f[0].isdigit(): continue
    i,q,k=f[0],f[1],f[2]
    R.setdefault(q,[])
    if k=='N': T[q]=int(f[4]); continue
    if k=='0': continue
    if k=='-1': R[q].append(('ERROR',f[4])); continue
    R[q].append((f[3],f[4],f[5],f[6]))
  return R,T
a,ta=load(sys.argv[1]); b,tb=load(sys.argv[2])
same=added=other=0; addl=[]; oth=[]
for q in a:
  x=a[q]; y=b.get(q)
  if y is None: oth.append((q,'missing')); other+=1; continue
  if x==y: same+=1; continue
  if len(y)>=1 and [r for r in x if r[:3]!=y[0][:3]]==y[1:] and y[0] not in x[:1]:
    added+=1; addl.append((q,y[0], 'moved' if any(r[:3]==y[0][:3] for r in x) else 'new')); continue
  other+=1; oth.append((q,x[:3],y[:3]))
print(f'queries {len(a)} same {same} located-first-rest-identical {added} other {other}')
for q,r,kind in addl: print('ADD\t'+q+'\t'+r[1]+'\t'+kind)
for o in oth: print('OTHER\t'+repr(o))
