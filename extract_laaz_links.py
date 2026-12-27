import sqlite3,sys
db,out=sys.argv[1],sys.argv[2]
c=sqlite3.connect(f'file:{db}?mode=ro',uri=True)
rows=c.execute("""select sl.lineIndex, b.title, l.targetLineIndex, ct.name
 from link l join book b on b.id=l.targetBookId join connection_type ct on ct.id=l.connectionTypeId
 join line sl on sl.id=l.sourceLineId
 where l.sourceBookId=(select id from book where title='אוצר לעזי רש"י')""").fetchall()
with open(out,'w') as f:
  for r in rows: f.write('\t'.join(map(str,r))+'\n')
print(len(rows))
