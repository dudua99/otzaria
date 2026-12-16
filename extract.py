import sqlite3,sys,hashlib,json
src,dst=sys.argv[1],sys.argv[2]
c=sqlite3.connect('file:%s?mode=ro'%src,uri=True)
tabs={r[0] for r in c.execute("select name from sqlite_master where type='table'")}
cols={r[1] for r in c.execute("pragma table_info(book)")}
cats={r[0]:(r[1],r[2]) for r in c.execute("select id,parentId,title from category")}
def path(cid):
    p=[];seen=0
    while cid is not None and cid in cats and seen<30:
        par,t=cats[cid]; p.append(t); cid=par; seen+=1
    return '/'.join(reversed(p))
auth={}
if 'book_author' in tabs and 'author' in tabs:
    for b,n in c.execute("select ba.bookId,a.name from book_author ba join author a on a.id=ba.authorId"): auth.setdefault(b,[]).append(n)
o=sqlite3.connect(dst); o.execute("drop table if exists b")
o.execute("create table b(id integer primary key,title text,path text,totalLines int,authors text,contentHash int,head text,headhash text)")
lcols={r[1] for r in c.execute("pragma table_info(line)")}
dc=None
if 'content' in lcols:
    q="select content from line where bookId=? order by lineIndex limit 5"
else:
    q="select c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex limit 5"
    if 'zstd_dict' in tabs:
        import zstandard
        dc=zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(c.execute('select dict from zstd_dict').fetchone()[0]))
def dec(x):
    if isinstance(x,bytes): return dc.decompress(x).decode() if dc else x.decode('utf-8','replace')
    return x or ''
txt=q
rows=[]
ch='contentHash' if 'contentHash' in cols else '0'
for bid,title,cid,tl,h in c.execute("select id,title,categoryId,totalLines,%s from book"%ch).fetchall():
    lines=[dec(r[0]) for r in c.execute(q,(bid,))]
    head='\n'.join(x or '' for x in lines)
    rows.append((bid,title,path(cid),tl,json.dumps(auth.get(bid,[]),ensure_ascii=False),h,head[:2000],hashlib.sha1(head.encode()).hexdigest()))
o.executemany("insert into b values(?,?,?,?,?,?,?,?)",rows); o.commit()
print(dst,len(rows),'linecol',txt)
