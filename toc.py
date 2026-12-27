import sqlite3,sys
db=sqlite3.connect('/root/db/seforim.db')
bid=int(sys.argv[1]); pat=sys.argv[2] if len(sys.argv)>2 else None
rows=db.execute('select e.id,e.parentId,e.level,e.lineId,t.text from tocEntry e join tocText t on t.id=e.textId where e.bookId=? order by e.id',(bid,)).fetchall()
print('book',bid,db.execute('select title from book where id=?',(bid,)).fetchone()[0],'toc',len(rows))
for r in rows:
    if pat is None or pat in r[4].split() or any(pat==w.strip('.:') for w in r[4].split()):
        print(r)
alt=db.execute('select count(*) from alt_toc_entry a join alt_toc_structure s on s.id=a.structureId where s.bookId=?',(bid,)).fetchone()
print('alt',alt)
