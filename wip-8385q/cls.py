import collections,sys
exp={}
for l in open('families2.tsv'):
  f=l.rstrip('\n').split('\t'); exp[f[1]]=(f[0],f[2])
rows=[l.rstrip('\n').split('\t') for l in open('changed.tsv')]
stat=collections.Counter(); wrong=[]; unk=[]
for fam,q,b,a in rows:
  after=a[6:].split(' | ')
  titles=[x.rsplit(' #',1)[0] for x in after]
  e=exp[q][1]
  if not e: stat[(fam,'no-exp')]+=1; unk.append((fam,q,b,a)); continue
  if titles[0]==e and len(titles)==1: stat[(fam,'right')]+=1
  elif e in titles: stat[(fam,'right-multi')]+=1
  else: stat[(fam,'WRONG')]+=1; wrong.append((fam,q,e,a))
for k,v in sorted(stat.items()): print(k,v)
open('wrong.tsv','w').write(''.join('\t'.join(x)+'\n' for x in wrong))
open('unk.tsv','w').write(''.join('\t'.join(x)+'\n' for x in unk))
