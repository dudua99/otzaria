import sqlite3,time
c=sqlite3.connect('file:/root/db/seforim.db?mode=ro',uri=True)
Q={
'altToc.entries':("""SELECT e.id, t.text, e.level, e.lineId, e.parentId, e.textId, n.number AS number FROM alt_toc_entry e JOIN tocText t ON e.textId = t.id LEFT JOIN alt_toc_entry_number n ON n.altTocEntryId = e.id AND typeof(n.number) = 'integer' AND n.number > 0 WHERE e.structureId IN (SELECT id FROM alt_toc_structure WHERE bookId = ?)""",[(1,),(103,),(28,)]),
'breadcrumb':("""WITH RECURSIVE chain(id, parentId, textId, level) AS ( SELECT te.id, te.parentId, te.textId, te.level FROM line l JOIN line_toc lt ON lt.lineId = l.id JOIN tocEntry te ON te.id = lt.tocEntryId WHERE l.bookId = ? AND l.lineIndex = ? UNION ALL SELECT te.id, te.parentId, te.textId, te.level FROM tocEntry te JOIN chain c ON te.id = c.parentId) SELECT t.text FROM chain c CROSS JOIN tocText t ON t.id = c.textId WHERE c.level > 0 ORDER BY c.level""",[(1,500),(382,3000)]),
'chapterStarts':("""SELECT t.text AS title, l.lineIndex AS lineIndex FROM book b JOIN alt_toc_structure s ON s.bookId = b.id JOIN alt_toc_entry e ON e.structureId = s.id JOIN tocText t ON t.id = e.textId JOIN line l ON l.id = e.lineId WHERE b.title = ? AND b.categoryId = ? AND s.key = 'Chapters' AND e.level = 0 ORDER BY l.lineIndex""",None),
'bookText.all':("""SELECT lc.content FROM line l LEFT JOIN line_content lc ON lc.id = l.id WHERE l.bookId = ?1 AND EXISTS (SELECT 1 FROM book WHERE id = ?1 AND title = ?2) ORDER BY l.lineIndex""",[(1,'בראשית'),(3860,'משנה ברורה')]),
'tocByBook':("SELECT * FROM tocEntry WHERE bookId = ?",[(1,),(3860,)]),
}
cat=c.execute("select categoryId from book where id=1").fetchone()[0]
Q['chapterStarts']=(Q['chapterStarts'][0],[('בראשית',cat)])
for k,(q,argsl) in Q.items():
    for a in argsl:
        ts=[]
        for i in range(3):
            s=time.perf_counter(); r=c.execute(q,a).fetchall(); ts.append((time.perf_counter()-s)*1000)
        plan=' ; '.join(x[3] for x in c.execute('EXPLAIN QUERY PLAN '+q,a))
        print(f'{k}{a}: rows={len(r)} warm={min(ts):.1f}ms | {plan[:170]}')
