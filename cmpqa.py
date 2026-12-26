import sys,re,collections
def load(f):
  d=collections.OrderedDict()
  for line in open(f,encoding='utf-8'):
    p=line.rstrip('\n').split('\t')
    if len(p)<4 or not p[0].isdigit(): continue
    while len(p)<7: p.append('')
    e=d.setdefault(p[1],{'rows':[],'n':0,'us':0})
    if p[2]=='N': e['n']=int(p[3]); e['us']=int(p[4] or 0)
    elif p[2] not in('0','-1'): e['rows'].append((p[3],p[4],p[5],p[6]))
  return d
A=load(sys.argv[1]); B=load(sys.argv[2])
lost=[];added=[];other=[]
for q in A:
  ra=[r[1:4] for r in A[q]['rows']]; rb=[r[1:4] for r in B[q]['rows']]
  if ra==rb: continue
  sa=set(ra); sb=set(rb)
  gone=[r for r in ra if r not in sb]; new=[r for r in rb if r not in sa]
  if not gone and len(new)==1 and rb[0]==new[0] and rb[1:]==ra: added.append((q,new[0][0]))
  elif not gone and len(new)==0 and rb[0]!=ra[0] and rb[1:]==[r for r in ra if r!=rb[0]]: added.append((q,'(moved up) '+rb[0][0]))
  else: other.append((q,gone,new,ra[:3],rb[:3]))
print('queries',len(A),'changed',len(added)+len(other),'located-first only',len(added),'other',len(other))
for q,x in added: print('  +',q,'=>',x)
for q,g,n,ra,rb in other:
  print('  OTHER',q,'\n     gone:',[x[0] for x in g][:6],'\n     new:',[x[0] for x in n][:6],'\n     A3:',[x[0] for x in ra],'\n     B3:',[x[0] for x in rb])
