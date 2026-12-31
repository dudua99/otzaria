import sys,collections,re
S=sys.argv[1]
par=[l.rstrip('\n').split('\t') for l in open(S+'/par.txt')]
qs=[l.rstrip('\n') for l in open(S+'/q54.txt')]
def load(f):
  rows=collections.defaultdict(list); N={}; T={}
  for l in open(f):
    p=l.rstrip('\n').split('\t')
    i=int(p[0])
    if p[2]=='N': N[i]=int(p[3]); T[i]=int(p[4]); continue
    if p[2] in('0','-1'): continue
    rows[i].append((p[3],p[4]))
  return rows,N,T
d,dn,dt=load(S+'/dev54.tsv'); f,fn,ft=load(S+'/fix54.tsv')
kinds=['פרשת X','X','רש"י פרשת X','<ספר> פרשת X','פרשת X שני']
stat=collections.defaultdict(lambda: collections.Counter())
def ok(ref,title,x,kind):
  loc=ref[len(title):] if ref.startswith(title) else ref
  w=' '+re.sub(r'\s+',' ',loc).strip()+' '
  good=(' '+x+' ') in w
  if kind==4: good=good and ' שני ' in w
  return good
newbad=[];lost=[]
for i,q in enumerate(qs):
  k=i%5; b,x=par[i//5]
  st=stat[kinds[k]]
  st['q']+=1
  st['dev_nonempty']+= bool(d[i]); st['fix_nonempty']+=bool(f[i])
  st['dev_top1ok']+= bool(d[i]) and ok(d[i][0][1],d[i][0][0],x,k)
  st['fix_top1ok']+= bool(f[i]) and ok(f[i][0][1],f[i][0][0],x,k)
  ds=set(d[i]); fs=set(f[i])
  for r in f[i]:
    if r not in ds and not ok(r[1],r[0],x,k): newbad.append((q,r[1]))
  for r in d[i]:
    if r not in fs and dn.get(i,0)<=50: lost.append((q,r[1]))
  st['dev_ms']+=dt.get(i,0)//1000; st['fix_ms']+=ft.get(i,0)//1000
for k in kinds:
  print(k, dict(stat[k]))
print('new rows not naming the parasha:',len(newbad))
for q,r in newbad[:40]: print('  NEW',q,'|',r)
print('dev rows missing on branch:',len(lost))
for q,r in lost[:40]: print('  LOST',q,'|',r)
print('--- lost where branch list not full (N<20):')
n=0
for i,q in enumerate(qs):
  if fn.get(i,0)>=20: continue
  fs=set(f[i])
  for r in d[i]:
    if r not in fs: n+=1; print('  LOST*',q,'| fixN',fn.get(i),'|',r[1])
print('count',n)
print('--- top1 changes:')
for i,q in enumerate(qs):
  a=d[i][0][1] if d[i] else '-'; b=f[i][0][1] if f[i] else '-'
  if a!=b: print('  ',q,'| dev:',a,'| fix:',b)
