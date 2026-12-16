import sqlite3,sys
db=sqlite3.connect('file:/root/lib/seforim.db?mode=ro',uri=True)
books=db.execute("select id,title from book where title like 'מאירי על %' order by id").fetchall()
out=[]
for M,title in books:
    base=title.replace('מאירי על ','')
    g=db.execute("select id from book where title=?",(base,)).fetchone()
    if not g: continue
    G=g[0]
    lines=db.execute("select id,lineIndex,charCount,heRef from line where bookId=?",(M,)).fetchall()
    idx={r[0]:r[1] for r in lines}
    cov=set()
    for lid,s,sl,tl in db.execute("select id,sourceBookId,sourceLineId,targetLineId from link where (sourceBookId=? and targetBookId=?) or (sourceBookId=? and targetBookId=?)",(G,M,M,G)).fetchall():
        side=0 if s==G else 1
        if db.execute("select 1 from link_suppressed_side where linkId=? and side=?",(lid,side)).fetchone(): continue
        start=idx[tl] if s==G else idx[sl]
        r=db.execute("select endLineIndex from link_range where linkId=? and side=?",(lid,1-side)).fetchone()
        end=r[0] if r else start
        cov.update(range(start,end+1))
    text=[r for r in lines if r[3]]
    c=sum(1 for r in text if r[1] in cov); ch=sum(r[2] for r in text if r[1] in cov); tch=sum(r[2] for r in text)
    out.append((title,len(text),c,round(100*ch/max(tch,1))))
for o in sorted(out,key=lambda o:o[3]): print(o)
