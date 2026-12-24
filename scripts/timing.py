# Median of 7 warm runs of app-shaped tocText/tocEntry queries on two DB files (read-only).
import sqlite3, sys, time, statistics
qs = [
 ("ORDER BY text scan", "SELECT count(*) FROM (SELECT * FROM tocText ORDER BY text)", ()),
 ("selectIdByText x2000", None, None),
 ("tocEntry by textId x2000", None, None),
]
for path in sys.argv[1:]:
    db = sqlite3.connect('file:%s?mode=ro' % path, uri=True)
    texts = [r[0] for r in db.execute("SELECT text FROM tocText WHERE id % 128 = 0 LIMIT 2000")]
    ids = [r[0] for r in db.execute("SELECT id FROM tocText WHERE id % 128 = 0 LIMIT 2000")]
    def run(name):
        if name.startswith("ORDER"): db.execute(qs[0][1]).fetchall()
        elif name.startswith("selectId"):
            for t in texts: db.execute("SELECT id FROM tocText WHERE text = ? LIMIT 1", (t,)).fetchall()
        else:
            for i in ids: db.execute("SELECT id, bookId, level FROM tocEntry WHERE textId = ?", (i,)).fetchall()
    for name,_,_ in qs:
        run(name); ts=[]
        for _ in range(7):
            s=time.perf_counter(); run(name); ts.append((time.perf_counter()-s)*1000)
        print(path, name, 'median ms %.1f' % statistics.median(ts))
