import sys,sqlite3
sys.path.insert(0,'/tmp/w/qa')
from years import year_of_book, c
ERA={'תורה שבכתב':0,'חז"ל':1,'גאונים':2,'ראשונים':3,'אחרונים':4,'מחברי זמננו':5}
def era(bid):
    gs=[ERA.get(r[0],6) for r in c.execute('select g.name from book_generation bg join generation g on g.id=bg.generationId where bg.bookId=?',(bid,))]
    return min(gs) if gs else 6
def menu(base):
    bid=c.execute('select id from book where title=?',(base,)).fetchone()[0]
    rows=c.execute("select distinct bt.id, bt.title from link k join book bt on bt.id=k.targetBookId join connection_type ct on ct.id=k.connectionTypeId where k.sourceBookId=? and ct.name='COMMENTARY'",(bid,)).fetchall()
    items=[(i,t,era(i),year_of_book(i)[0]) for i,t in rows]
    present={t for _,t,_,_ in items}; eras={t:e for _,t,e,_ in items}; yrs={t:y for _,t,_,y in items}
    old=sorted(items,key=lambda x:(x[2],x[1]))
    def nb(t):
        if t.startswith('פסקי ') and yrs[t] is None:
            b=t[5:]
            if b in present and eras[b]==eras[t]: return b
        return None
    def key(x):
        t=x[1]; a=nb(t) or t; e=eras[a]; y=yrs[a]
        yk=(0,y) if (e in (2,3,4,5) and y is not None) else (1,0)
        if e not in (2,3,4,5): yk=(0,0)
        return (e,yk,a,1 if nb(t) else 0,t)
    new=sorted(items,key=key)
    return old,new
names={0:'תורה שבכתב',1:'חז"ל',2:'גאונים',3:'ראשונים',4:'אחרונים',5:'מחברי זמננו',6:'שאר'}
for base in sys.argv[1:]:
    old,new=menu(base)
    print(f'### {base} ({len(old)})')
    for i in range(max(len(old),len(new))):
        o=old[i]; n=new[i]
        print(f'{i+1:>2}. {names[o[2]]:<10} {o[1]:<45} | {n[1]} ({n[3] or "—"})')
