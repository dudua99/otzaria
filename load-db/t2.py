import sqlite3,time
c=sqlite3.connect('file:/root/db/seforim.db?mode=ro',uri=True)
Q={
'altflat.range':"SELECT (SELECT MIN(id) FROM alt_toc_entry) AS lo,(SELECT MAX(id) FROM alt_toc_entry) AS hi,(SELECT COUNT(*) FROM alt_toc_entry) AS n",
'altflat.distinctText':"SELECT DISTINCT textId FROM alt_toc_entry",
'altflat.numbers':"SELECT n.altTocEntryId, n.number, e.textId FROM alt_toc_entry_number n CROSS JOIN alt_toc_entry e ON e.id = n.altTocEntryId WHERE typeof(n.number) = 'integer' AND n.number > 0",
'acronym.all':"SELECT a.bookId, a.term, b.title FROM book_acronym a LEFT JOIN book b ON b.id = a.bookId ORDER BY a.bookId",
'books.all':"SELECT id, title, categoryId, orderIndex FROM book",
'category.closureRoot':"SELECT b.id, b.title, CASE WHEN b.isBaseBook = 1 THEN (SELECT r.title FROM category_closure cc JOIN category r ON r.id = cc.ancestorId WHERE cc.descendantId = b.categoryId AND r.parentId IS NULL LIMIT 1) END AS root FROM book b",
'tocText.count':"SELECT COUNT(*) FROM tocText",
'book_has_links.all':"SELECT * FROM book_has_links",
}
for k,q in Q.items():
    ts=[]
    for i in range(3):
        s=time.perf_counter(); r=c.execute(q).fetchall(); ts.append((time.perf_counter()-s)*1000)
    plan=' ; '.join(x[3] for x in c.execute('EXPLAIN QUERY PLAN '+q))
    print(f'{k}: rows={len(r)} first={ts[0]:.0f} warm={min(ts):.0f} ms | {plan[:150]}')
