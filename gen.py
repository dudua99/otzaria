import sqlite3, random, re, collections
random.seed(20261227)
c=sqlite3.connect('file:/tmp/v44/seforim.db?mode=ro',uri=True)
nik=re.compile(r'[\u0591-\u05C7]')
def toks(s):
    s=nik.sub('',s); s=re.sub(r'[^\u05D0-\u05EA0-9 ]',' ',s.replace('"','').replace("'",''))
    return s.split()
books={r[0]:r[1] for r in c.execute("select id,title from book")}
cnt={r[0]:r[1] for r in c.execute("select bookId,count(*) from tocEntry group by bookId")}
cand=[b for b,n in cnt.items() if 3<=n<=3000 and b in books and len(toks(books[b]))<=4]
random.shuffle(cand)
gw=collections.Counter()
for (t,) in c.execute("select text from tocText"):
    for w in set(toks(t)): gw[w]+=1
common=[w for w,n in gw.most_common(4000) if len(w)>=3 and not w.startswith('ה')]
A,B,C,D,E,F=[],[],[],[],[],[]
for b in cand:
    title=' '.join(toks(books[b]))
    heads=[r[0] for r in c.execute("select tt.text from tocEntry te join tocText tt on tt.id=te.textId where te.bookId=? ",(b,))]
    bt=set(w for h in heads for w in toks(h))
    hw=[w for w in bt if w.startswith('ה') and len(w)>=4 and w[1:] not in bt]
    if hw and len(A)<450:
        w=random.choice(hw); A.append(f'{title} {w[1:]}')
        if gw.get(w[1:],0)>=20 and len(D)<250: D.append(f'{title} {w[1:]}')
        # with the next token of that heading (number etc)
        for h in heads:
            tt=toks(h)
            if w in tt and tt.index(w)+1<len(tt) and len(F)<200:
                j=tt.index(w); F.append(f'{title} {" ".join([w[1:]]+tt[j+1:j+3])}'); break
    if bt and len(B)<350:
        B.append(f'{title} {random.choice(sorted(bt))}')
    if heads and len(C)<300:
        h=' '.join(toks(random.choice(heads))[:4])
        if h: C.append(f'{title} {h}')
    if len(E)<250:
        w=random.choice(common)
        if w not in bt: E.append(f'{title} {w}')
    if len(A)>=450 and len(B)>=350 and len(C)>=300 and len(E)>=250: break
extra=['בעלי הנפש וסתות','בעלי הנפש הוסתות','בעלי הנפש כתמים','בעלי הנפש כתמים סימן א','וסתות','שולחן ערוך יורה דעה הלכות נדה','רמבם לכות שבת','רמבם הלכות שבת פרק א','משנה ברורה לכות שבת','ספר המצוות שורשים','מסילת ישרים זהירות','חובות הלבבות שער בטחון','כוזרי מאמר א','שערי תשובה שער א']
qs=[]; seen=set()
for tag,L in (('X',extra),('A',A),('D',D),('F',F),('B',B),('C',C),('E',E)):
    for q in L:
        if q not in seen: seen.add(q); qs.append((tag,q))
open('/tmp/w/q/queries.txt','w').write('\n'.join(q for _,q in qs)+'\n')
open('/tmp/w/q/tags.tsv','w').write('\n'.join(f'{t}\t{q}' for t,q in qs)+'\n')
print(collections.Counter(t for t,_ in qs), len(qs))
