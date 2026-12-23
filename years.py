import gzip,json,sqlite3,re,sys
d=json.load(gzip.open('/tmp/w/qa/bio.json.gz')); E={x['id']:x for x in d['entries']}
links=json.load(open('/tmp/w/qa/author_biographies.json',encoding='utf-8'))['authors']
def gy(x):
    g=((x or {}).get('died') or {}).get('gregorian')
    if g is None: return None
    g=str(g).strip()
    if not re.fullmatch(r'-?\d{1,4}',g): return None
    y=int(g); return None if y==0 else y
c=sqlite3.connect('/tmp/w/db/seforim.db')
def year_of_book(bid):
    names=[r[0] for r in c.execute('select a.name from book_author ba join author a on a.id=ba.authorId where ba.bookId=?',(bid,))]
    if not names: return None,names
    ys=set()
    for n in names:
        q=links.get(n); y=gy(E.get(q)) if q else None
        if y is None: return None,names
        ys.add(y)
    return (ys.pop() if len(ys)==1 else None),names
if __name__=='__main__':
    base=sys.argv[1]
    bid=c.execute('select id from book where title=?',(base,)).fetchone()[0]
    rows=c.execute("select distinct bt.id, bt.title from link k join book bt on bt.id=k.targetBookId join connection_type ct on ct.id=k.connectionTypeId where k.sourceBookId=? and ct.name='COMMENTARY'",(bid,)).fetchall()
    for i,t in sorted(rows,key=lambda r:r[1]):
        y,n=year_of_book(i); print(i,t,y,n)
