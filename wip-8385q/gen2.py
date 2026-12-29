import sqlite3, random, re, sys
random.seed(8385)
c=sqlite3.connect(sys.argv[1])
cats={r[0]:(r[1],r[2]) for r in c.execute('select id,parentId,title from category')}
def path(i):
  t=[]
  while i and i in cats: t.insert(0,cats[i][1]); i=cats[i][0]
  return '/'.join(t)
books=[(r[0],r[1],path(r[2])) for r in c.execute('select id,title,categoryId from book')]
H='אבגדהוזחטיכלמנסעפצקרשת'
def heb(n):
  vals=[(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]
  s=''
  while n>=400: s+='ת'; n-=400
  if n in (15,16): return s+('טו' if n==15 else 'טז')
  for v,ch in vals:
    if v<400 and n>=v: s+=ch; n-=v
  return s
T={'ברכות':64,'שבת':157,'עירובין':105,'פסחים':121,'שקלים':22,'יומא':88,'סוכה':56,'ביצה':40,'ראש השנה':35,'תענית':31,'מגילה':32,'מועד קטן':29,'חגיגה':27,'יבמות':122,'כתובות':112,'נדרים':91,'נזיר':66,'סוטה':49,'גיטין':90,'קידושין':82,'בבא קמא':119,'בבא מציעא':119,'בבא בתרא':176,'סנהדרין':113,'מכות':24,'שבועות':49,'עבודה זרה':76,'הוריות':14,'זבחים':120,'מנחות':110,'חולין':142,'בכורות':61,'ערכין':34,'תמורה':34,'כריתות':28,'מעילה':22,'תמיד':33,'נדה':73}
Q={}
EXP={}
def add(fam,q,exp=''):
  q=re.sub(r'\s+',' ',q).strip()
  if q and q not in Q: Q[q]=fam; EXP[q]=exp
def dafs(mx):
  inr=random.sample(range(2,mx+1),min(3,mx-1))
  out=[mx+random.randint(1,30), mx+random.randint(31,120)]
  return inr,out
# 1 tractate + daf exists / not
for t,mx in T.items():
  inr,out=dafs(mx)
  for d in inr:
    for f in ['{t} דף {d}','{t} דף {d} עמוד ב','{t} {d}','מסכת {t} דף {d}','{t} דף {d}:','{t} דף {d} ע"א']: add('A-tractate-daf-exists',f.format(t=t,d=heb(d)))
  for d in out:
    for f in ['{t} דף {d}','{t} דף {d} עמוד ב','{t} {d}','מסכת {t} דף {d}']: add('B-tractate-daf-missing',f.format(t=t,d=heb(d)))
# 2 commentator + tractate + daf
comm=[]
for bid,title,p in books:
  if not p.startswith('תלמוד בבלי'): continue
  for t in T:
    m=re.match(r'^(.*?)\s*(?:על\s+)?(?:מסכת\s+)?'+re.escape(t)+r'$',title)
    if m and m.group(1).strip():
      comm.append((m.group(1).strip(),t,title)); break
random.shuffle(comm)
for short,t,title in comm[:700]:
  e=title
  mx=T[t]; inr,out=dafs(mx)
  add('C-comm-daf-exists',f'{short} {t} דף {heb(inr[0])}',e)
  add('C-comm-daf-exists',f'{short} {t} {heb(inr[1])}',e)
  add('D-comm-daf-missing',f'{short} {t} דף {heb(out[0])}',e)
  add('C2-comm-al-daf',f'{short} על {t} דף {heb(inr[2] if len(inr)>2 else inr[0])}',e)
# 3 acronyms + daf
acr=[(r[0],r[1]) for r in c.execute('select bookId,term from book_acronym')]
bp={b[0]:b[2] for b in books}
TT={b[0]:b[1] for b in books}
tal=[a for a in acr if bp.get(a[0],'').startswith(('תלמוד','משנה'))]
oth=[a for a in acr if not bp.get(a[0],'').startswith(('תלמוד','משנה'))]
for bid,term in random.sample(tal,min(700,len(tal))):
  d=heb(random.randint(2,60))
  add('E-acronym-talmud-daf',f'{term} דף {d}',TT[bid]); 
  if random.random()<.5: add('E-acronym-talmud-daf',f'{term} {d}',TT[bid])
for bid,term in random.sample(oth,min(500,len(oth))):
  add('F-acronym-other-daf',f'{term} דף {heb(random.randint(2,60))}',TT[bid])
# 4 book + siman
for b,mx in [('שולחן ערוך אורח חיים',697),('שולחן ערוך יורה דעה',403),('שולחן ערוך אבן העזר',178),('שולחן ערוך חושן משפט',427),('משנה ברורה',697),('טור אורח חיים',697),('ביאור הלכה',697),('מגן אברהם',697),('ט"ז אורח חיים',697),('ש"ך יורה דעה',403),('קיצור שולחן ערוך',221),('ערוך השולחן אורח חיים',697),('שו"ע או"ח',697),('אורח חיים',697),('יורה דעה',403)]:
  for _ in range(6):
    s=heb(random.randint(1,mx)); add('G-book-siman',f'{b} סימן {s}'); add('G-book-siman',f'{b} {s}')
  add('H-book-siman-wrong-daf',f'{b} דף {heb(random.randint(2,mx))}')
  add('H-book-siman-wrong-daf',f'{b} דף {heb(random.randint(2,90))} עמוד ב')
  add('G-book-siman-missing',f'{b} סימן {heb(mx+random.randint(1,50))}')
# 5 random titles + daf
sample=random.sample(books,1500)
for bid,title,p in sample:
  add('I-random-title-daf',f'{title} דף {heb(random.randint(2,150))}',title)
for bid,title,p in random.sample(books,400):
  w=title.split()
  if len(w)>=2: add('J-two-words-daf',f'{w[0]} {w[1]} דף {heb(random.randint(2,80))}')
  if len(w)>=3: add('J-first-word-daf',f'{w[0]} דף {heb(random.randint(2,80))}')
# 6 daf-like words
for q in ['דף','דף כה','כה','עמוד ב','דף ב עמוד א','כה דף','דף דף','דף כה עמוד','עמוד','עמוד כה','דף א','דף תתק','בבא דף כה','תורה דף ה','גמרא דף כה','תלמוד דף ב','משנה דף ה','ירושלמי דף ה','מסכת דף כה','רש"י דף כה','תוספות דף כה','רא"ש דף כה','ר"ן דף כה','רי"ף דף כה','מהרש"א דף כה','בבלי דף ה','זהר דף קכה','זוהר דף קכה עמוד א','תיקוני זוהר דף כה','מדרש רבה דף ה','ספרא דף ה','שם דף כה','שם','ע"ב','דף ה ע"ב','דף כה.','דף כה:','בדף כה','מדף כה','לדף כה']: add('K-daf-like',q)
words='שלום אמת חיים תורה אור לב ים יד כף עין ראש רבי מורה נבוכים דרך שער בית ספר מאור אבן עץ הלכות פסקים חידושים תשובות שאלות קונטרס מגיד מישרים נחל עמק פני משנה גבורות ברכה שמחה נפש רוח נשמה דעת חכמה בינה'.split()
for w in words:
  add('L-word-daf',f'{w} דף {heb(random.randint(2,60))}')
  add('L-word-daf',f'{w} דף {heb(random.randint(2,60))} עמוד ב')
# 7 number-like titles
for bid,title,p in books:
  w=title.split()[0]
  if re.fullmatch(r'[א-ת]{1,3}',w) and all(ch in H for ch in w) and len(w)<=2:
    add('M-numberlike-title-daf',f'{title} דף {heb(random.randint(2,60))}',title)
    add('M-numberlike-title-daf',f'{w} {heb(random.randint(2,60))} דף {heb(random.randint(2,60))}')
# 8 yerushalmi / mishna / rif
for t in random.sample(list(T),20):
  add('N-other-corpus-daf',f'ירושלמי {t} דף {heb(random.randint(2,40))}')
  add('N-other-corpus-daf',f'משנה {t} דף {heb(random.randint(2,40))}')
  add('N-other-corpus-daf',f'רי"ף {t} דף {heb(random.randint(2,T[t]))}')
  add('N-other-corpus-daf',f'רא"ש {t} דף {heb(random.randint(2,T[t]))}')
  add('N-other-corpus-daf',f'ראש {t} דף {heb(random.randint(2,T[t]))}')
  add('N-other-corpus-daf',f'רמב"ם {t} דף {heb(random.randint(2,40))}')
for l in open(sys.argv[2]):
  add('O-8379-set',l.strip())
with open(sys.argv[3],'w') as f:
  for q,fam in Q.items(): f.write(q+'\n')
with open(sys.argv[4],'w') as f:
  for q,fam in Q.items(): f.write(fam+'\t'+q+'\t'+EXP[q]+'\n')
from collections import Counter
print(len(Q)); print(Counter(Q.values()))
