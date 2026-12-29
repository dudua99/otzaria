import collections,json
exp={}
for l in open('families2.tsv'):
  f=l.rstrip('\n').split('\t'); exp[f[1]]=(f[0],f[2])
C=collections.OrderedDict()
seen=set()
for l in open('cand_all.tsv'):
  f=l.rstrip('\n').split('\t')
  q,t,r,ea,da,p=f[1],f[2],int(f[3]),f[4]=='true',f[5]=='true',f[6]
  if (q,t) in seen: continue
  seen.add((q,t)); C.setdefault(q,[]).append(dict(t=t,r=r,p=p))
L=json.load(open('labels.json'))
WRONGT=('מאירי על מסכת שקלים','מרומי שדה על מסכת','באורי הגר״א על משנה מסכת תמיד','הקדמת הש״ך','אסתר רבה','רוח אליהו','תרגום על שיר','סדורו של שבת','ירושלמי מבואר ומפורש','תפארת יעקב אבן העזר','הגהות הב"ח על רי"ף')
def label(q,t):
  if q in L and L[q][2]==t: return L[q][0]
  fam,e=exp.get(q,('?',''))
  if e: return 'right' if t==e else 'wrong?'
  if t.startswith(WRONGT): return 'wrong'
  return 'unk'
def uniq(c):
  if not c: return None
  b=min(x['r'] for x in c); bb=[x for x in c if x['r']==b]
  return bb[0]['t'] if len(bb)==1 else None
bav=lambda x:x['p'].startswith('תלמוד בבלי')
rules={
 'A current':lambda c:uniq(c),
 'B drop rank2':lambda c:uniq([x for x in c if x['r']!=2]),
 'C drop rank2 + bavli first':lambda c:uniq([x for x in c if x['r']!=2 and bav(x)] or [x for x in c if x['r']!=2]),
 'D none if best rank2':lambda c:None if min(x['r'] for x in c)==2 else uniq(c),
 'E none if best rank2 + bavli first':lambda c:(lambda cc:None if not cc or min(x['r'] for x in cc)==2 else uniq(cc))([x for x in c if bav(x)] or c),
}
out={}
for name,rule in rules.items():
  cnt=collections.Counter(); picks={}
  for q,c in C.items():
    t=rule(c)
    if t: picks[q]=t; cnt[label(q,t)]+=1
  out[name]=picks
  print(name,len(picks),dict(cnt))
json.dump(out,open('sim.json','w'),ensure_ascii=False)
