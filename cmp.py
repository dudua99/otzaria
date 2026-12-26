import collections,sys
def load(f):
  d=collections.OrderedDict()
  import re
  lines=[]
  for line in open(f,encoding='utf-8'):
    line=line.rstrip('\n')
    if re.match(r'^\d+\t',line) and len(line.split('\t'))>=7: lines.append(line)
    elif lines and not re.match(r'^\d+\t',line): lines[-1]+=' '+line
    else: lines.append(line)
  for line in lines:
    p=line.split('\t')
    while len(p)<7: p.append('')
    i,q,k=p[0],p[1],p[2]
    e=d.setdefault(i,{'q':q,'rows':[],'n':0})
    if k=='N': e['n']=int(p[3])
    elif k not in('0','-1'): e['rows'].append((p[3],p[4],p[5],p[6]))
  return d
b=load('before.tsv'); a=load('after.tsv')
changed=[]
for i in b:
  rb=b[i]['rows']; ra=a[i]['rows']
  if [r[1:4] for r in rb]!=[r[1:4] for r in ra] or b[i]['n']!=a[i]['n']:
    first = (rb[:1] and rb[0][2:4])!=(ra[:1] and ra[0][2:4])
    changed.append((i,b[i]['q'],first,b[i]['n'],a[i]['n'],rb,ra))
print('queries',len(b),'changed',len(changed),'first changed',sum(1 for c in changed if c[2]))
for i,q,first,nb,na,rb,ra in changed:
  print(f"\n#{i} [{q}] first_changed={first} n {nb}->{na}")
  sa=set(r[1:4] for r in ra); sb=set(r[1:4] for r in rb)
  print("  B1:", rb[0][1] if rb else '-', "| A1:", ra[0][1] if ra else '-')
  for r in rb:
    if r[1:4] not in sa: print("   - gone(top8):", r[1])
  for r in ra:
    if r[1:4] not in sb: print("   + new(top8):", r[1])
