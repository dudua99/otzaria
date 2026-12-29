import sqlite3,random,re,sys
random.seed(424242)
c=sqlite3.connect(sys.argv[1])
Q={}
def add(f,q):
  q=re.sub(r'\s+',' ',q).strip()
  if q and q not in Q: Q[q]=f
# 1. host books "X על S" with alt toc: level-1 entry names + subject (+ daf from level2 text)
hosts=list(c.execute("select b.id,b.title,s.id from book b join alt_toc_structure s on s.bookId=b.id where b.title like '% על %'"))
random.shuffle(hosts)
for bid,title,sid in hosts[:400]:
  subj=title.rsplit(' על ',1)[1]
  rows=list(c.execute("select t.text,e.id,e.level from alt_toc_entry e join tocText t on t.id=e.textId where e.structureId=? and e.level<=2 limit 400",(sid,)))
  if not rows: continue
  for text,eid,lvl in random.sample(rows,min(3,len(rows))):
    text=re.sub(r'[\[\]\(\)]','',text).strip()
    if not text or len(text)>40: continue
    add('H1-entry-al-subject',f'{text} על {subj}')
    add('H2-entry-subject',f'{text} {subj}')
    add('H3-al-subject-entry',f'על {subj} {text}')
    w=text.split()
    if len(w)>=2: add('H4-al-inside-entry',f'{w[0]} על {" ".join(w[1:])} {subj}')
# 2. titles with " על " : query = title (+ location) and title without על
books=[r for r in c.execute("select id,title from book where title like '% על %'")]
for bid,t in random.sample(books,700):
  n=random.choice(['א','ב','ג','ה','י','כ','ל'])
  add('T1-title-al',f'{t} {n}')
  add('T2-title-no-al',t.replace(' על ',' ',1)+f' {n}')
  w=t.split(' על ')
  add('T3-al-swapped',f'{w[-1]} על {w[0]} {n}')
# 3. random al insertion into plain queries
plain=[l.strip() for l in open(sys.argv[2]) if ' על ' not in l and len(l.split())>=2]
for q in random.sample(plain,1200):
  w=q.split(); i=random.randint(0,len(w))
  add('R1-al-random-pos',' '.join(w[:i]+['על']+w[i:]))
# 4. commentators on Talmud: "חידושי X על <tractate> <daf>"
for nm in ['חידושי הר"ן','חידושי הרשב"א','חידושי הריטב"א','חידושי הרמב"ן','תוספות הרא"ש','שיטה מקובצת','תוספות רי"ד','מאירי','רבנו חננאל','רש"י','תוספות','ר"ן','רא"ש','חידושי רבי עקיבא איגר','פני יהושע','מהרש"א']:
  for t in random.sample(['ברכות','שבת','עירובין','פסחים','יומא','סוכה','ביצה','מגילה','יבמות','כתובות','נדרים','גיטין','קידושין','בבא קמא','בבא מציעא','בבא בתרא','סנהדרין','מכות','שבועות','עבודה זרה','זבחים','מנחות','חולין','נדה'],6):
    d=random.choice(['ב','ה','ט','יא','כ','כה','לג','מ','נ'])
    add('C1-name-al-tractate-daf',f'{nm} על {t} {d}')
    add('C1-name-al-tractate-daf',f'{nm} על {t} {d}:')
    add('C2-name-al-tractate',f'{nm} על {t}')
    add('C3-name-tractate-daf',f'{nm} {t} {d}')
for w in ['על','על פסחים','על התורה','על הש"ס','על בראשית א','רש"י על','פירוש על','חידושים על','הערות על','ביאור על']: add('K-al-short',w)
open('queries_al.txt','w').write('\n'.join(Q)+'\n')
open('families_al.tsv','w').write(''.join(f'{f}\t{q}\n' for q,f in Q.items()))
from collections import Counter; print(len(Q),Counter(Q.values()))
