import sys,collections
def load(f):
  d=collections.OrderedDict()
  for l in open(f):
    if not l.split("\t")[0].isdigit() or l.count("\t")<3: continue
    x=l.rstrip('\n').split('\t')
    if x[2]=='N': continue
    d.setdefault((int(x[0]),x[1]),[]).append(x[3]+'|'+x[4] if x[2]!='0' else '(none)')
  return d
a,b=load(sys.argv[1]),load(sys.argv[2])
ch=[k for k in a if a[k]!=b.get(k)]
top=[k for k in ch if a[k][0]!=b[k][0]]
print('queries',len(a),'changed',len(ch),'top1 changed',len(top))
for k in ch[:int(sys.argv[3]) if len(sys.argv)>3 else 40]:
  print(k[1],'\n  dev :',a[k][:4],'\n  rule:',b[k][:4])
