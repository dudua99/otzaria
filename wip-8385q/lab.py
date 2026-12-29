import collections,re
exp={}
for l in open('families2.tsv'):
  f=l.rstrip('\n').split('\t'); exp[f[1]]=(f[0],f[2])
dbg={}
for l in open('dbg.tsv'):
  f=l.rstrip('\n').split('\t')
  dbg.setdefault(f[1],dict(title=f[2],rank=int(f[3]),term=f[4],prefix=f[7]=='true',n=int(f[8])))
rows=[l.rstrip('\n').split('\t') for l in open('changed.tsv')]
# manual labels for no-expected queries
WRONG_TITLES_FOR_QUERY_PREFIX=[]
def manual(q,t):
  fam=exp[q][0]
  if t.startswith(('מאירי על מסכת שקלים','מרומי שדה על מסכת','באורי הגר״א על משנה מסכת תמיד','הקדמת הש״ך','אסתר רבה','רוח אליהו','תרגום על שיר','סדורו של שבת','ירושלמי מבואר ומפורש')): return 'wrong'
  if q.startswith(('כליל ','סדורו ')): return 'wrong'
  if fam in('A-tractate-daf-exists','B-tractate-daf-missing','O-8379-set','H-book-siman-wrong-daf'): return 'right'
  if fam=='J-two-words-daf':
    return 'right' if dbg[q]['rank']==0 else 'doubtful'
  if fam=='N-other-corpus-daf':
    if t.startswith('רמב"ם על משנה'): return 'doubtful'
    return 'right'
  if q=='ספרא דף ה': return 'right'
  return 'doubtful'
lab={}
for fam,q,b,a in rows:
  t=a[6:].split(' | ')[0].rsplit(' #',1)[0]
  e=exp[q][1]
  if e:
    if t==e: l='right'
    else: l='wrong'
  else: l=manual(q,t)
  lab[q]=(l,fam,t)
# fix known ambiguous expected-wrong ones to doubtful
for q in ['ני"ס דף לח','משל"מ דף ג','בנין שלמה דף כה','ר"ן שבת דף קסט','ע"י חגיגה דף מד','נוסח הגרא דף נד']:
  if q in lab: lab[q]=('doubtful',)+lab[q][1:]
for q in ['בנין שלמה דף כה']: lab[q]=('right',)+lab[q][1:]
print(collections.Counter(v[0] for v in lab.values()))
rules={
 'R0 current':lambda d:True,
 'R1 rank0 or only-hit':lambda d:d['rank']==0 or d['n']==1,
 'R2 rank!=2':lambda d:d['rank']!=2,
 'R3 (rank0 or only) and rank!=2':lambda d:(d['rank']==0 or d['n']==1) and d['rank']!=2,
 'R4 rank<=1 or only':lambda d:d['rank']<=1 or d['n']==1,
 'R5 rank0 or (only and rank!=2)':lambda d:d['rank']==0 or (d['n']==1 and d['rank']!=2),
}
for name,r in rules.items():
  c=collections.Counter()
  for q,(l,fam,t) in lab.items():
    d=dbg.get(q)
    if d is None: c[('no-dbg',l)]+=1; continue
    c[(('kept' if r(d) else 'dropped'),l)]+=1
  print(name,sorted(c.items()))
import json
json.dump({q:list(v)+[dbg.get(q)] for q,v in lab.items()},open('labels.json','w'),ensure_ascii=False)
