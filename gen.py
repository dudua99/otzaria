import sqlite3, random, re
random.seed(8297)
c=sqlite3.connect('file:/root/v44/seforim.db?mode=ro',uri=True)
titles=[r[0] for r in c.execute("select title from book")]
tset=set(titles)
def heb(n):
  ones="אבגדהוזחט"; tens="יכלמנסעפצ"; s=""
  while n>=100:
    k=min(n//100,4); s+="קרשת"[k-1]; n-=k*100
  if n==15: return s+"טו"
  if n==16: return s+"טז"
  if n>=10: s+=tens[n//10-1]; n%=10
  if n: s+=ones[n-1]
  return s
nums=set(heb(n) for n in range(1,500))
Q=[]; add=Q.append
# 1. "full title + start of the next word" that is a numeral and starts a longer title
combos=set()
for b in titles:
  w=b.split(' ')
  for i in range(1,len(w)):
    a=' '.join(w[:i])
    if a not in tset: continue
    nxt=w[i]
    for L in (1,2,3):
      p=nxt[:L]
      if len(nxt)>L and p in nums: combos.add((a,p))
combos=sorted(combos)
print('combos',len(combos))
for a,p in random.sample(combos,min(700,len(combos))):
  add(a+' '+p); add(a+' '+p+':'); add(a+' '+p+'.')
# 2. aliases that are a title prefix of other books, + numeral
ac=c.execute("select b.title, a.term from book_acronym a join book b on b.id=a.bookId").fetchall()
pref=[]
for t,term in ac:
  if any(x.startswith(term+' ') for x in titles if x!=t): pref.append(term)
pref=sorted(set(pref)); print('alias prefixes',len(pref))
for term in random.sample(pref,min(250,len(pref))):
  add(term+' '+heb(random.randint(1,30))); add(term+' '+heb(random.randint(2,60))+'.')
# 3. random titles with number / amud mark
for t in random.sample(titles,400):
  n=heb(random.randint(1,40)); add(t+' '+n); add(t+' '+n+random.choice('.:'))
# 4. issue and review queries
for q in ['דברים טו','משלי י','דברים טו:','דברים טו.','דברים טובים','ויקרא א','קהלת י','עזרא ב','צורת בית המקדש לה','ערך שי ח','שערי צדק ב','מעשה רב ה','תשובות הגאונים ה','עץ חיים א','מנורת המאור א','אור הישר י','שמות רב','דברים רב','לקט נ"ח','זבחים ה:','זבחים ה.','זבחים ב.','זבחים ב:','משנה ברורה א','שמות ב.','בראשית טו:','במדבר ב.','תהלים טו:','חובות הלבבות ב','ברכות ב.','שבת ב:','יומא ב.','פסחים טו:','מגילה ב.','בבא בתרא ב.','דברים טו ז','משלי י א','ישעיה טו:','ירמיה ב.']:
  add(q)
seen=set(); out=[]
for q in Q:
  if q and q not in seen and '\t' not in q: seen.add(q); out.append(q)
open('/root/cmp/q_new.txt','w').write('\n'.join(out)+'\n')
print(len(out))
