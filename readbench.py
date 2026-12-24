"""Reader-like query timing, swollen vs compacted, alternating order, cold (fadvise DONTNEED) and warm.
usage: readbench.py A.db B.db rounds out.json"""
import sqlite3, os, sys, time, random, json, statistics
A, B, R, OUT = sys.argv[1], sys.argv[2], int(sys.argv[3]), sys.argv[4]
def drop(path):
    for suf in ('',):
        fd = os.open(path + suf, os.O_RDONLY); os.fsync(fd) if False else None
        os.posix_fadvise(fd, 0, 0, os.POSIX_FADV_DONTNEED); os.close(fd)
c0 = sqlite3.connect(f'file:{A}?mode=ro', uri=True)
books = [r[0] for r in c0.execute("select bookId from line group by bookId order by count(*) desc limit 200")]
rnd = random.Random(7); books = rnd.sample(books, 20)
work = []
for b in books:
    n = c0.execute('select max(lineIndex) from line where bookId=?', (b,)).fetchone()[0] or 0
    work.append((b, rnd.randint(0, max(0, n - 60))))
c0.close()
def run(path):
    c = sqlite3.connect(f'file:{path}?mode=ro', uri=True)
    t = {'toc': [], 'page': [], 'commentary': []}
    for b, start in work:
        s = time.perf_counter()
        c.execute('select te.id, te.parentId, te.level, te.lineId, tt.text from tocEntry te join tocText tt on tt.id = te.textId where te.bookId = ? order by te.id', (b,)).fetchall()
        t['toc'].append((time.perf_counter() - s) * 1000)
        s = time.perf_counter()
        rows = c.execute('select l.id, l.lineIndex, l.heRef, lc.* from line l left join line_content lc on lc.id = l.id where l.bookId = ? and l.lineIndex between ? and ? order by l.lineIndex', (b, start, start + 50)).fetchall()
        t['page'].append((time.perf_counter() - s) * 1000)
        ids = [r[0] for r in rows]
        s = time.perf_counter()
        q = ','.join('?' * len(ids)) or 'NULL'
        c.execute(f'select * from link where sourceLineId in ({q}) order by sourceLineId, targetBookOrderIndex, targetLineIndex', ids).fetchall()
        c.execute(f'select * from link where targetLineId in ({q})', ids).fetchall()
        t['commentary'].append((time.perf_counter() - s) * 1000)
    c.close()
    return {k: sum(v) for k, v in t.items()}
res = {'A': {'cold': [], 'warm': []}, 'B': {'cold': [], 'warm': []}}
for r in range(R):
    order = [('A', A), ('B', B)] if r % 2 == 0 else [('B', B), ('A', A)]
    for key, path in order:
        drop(path)
        res[key]['cold'].append(run(path))
        res[key]['warm'].append(run(path))
summ = {}
for key in res:
    for mode in res[key]:
        for q in ('toc', 'page', 'commentary'):
            v = [x[q] for x in res[key][mode]]
            summ[f'{key}.{mode}.{q}'] = {'median_ms_20books': round(statistics.median(v), 2), 'min': round(min(v), 2), 'max': round(max(v), 2), 'n': len(v)}
json.dump({'A': A, 'B': B, 'rounds': R, 'summary': summ, 'raw': res}, open(OUT, 'w'), indent=1)
for k, v in summ.items(): print(k, v)
