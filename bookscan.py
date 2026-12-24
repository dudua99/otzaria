import sqlite3, os, sys, time, statistics
A, B, R = sys.argv[1], sys.argv[2], int(sys.argv[3])
def drop(p):
    fd = os.open(p, os.O_RDONLY); os.posix_fadvise(fd, 0, 0, os.POSIX_FADV_DONTNEED); os.close(fd)
c = sqlite3.connect(f'file:{A}?mode=ro', uri=True)
big = [r[0] for r in c.execute('select bookId from line group by bookId order by count(*) desc limit 3')]
c.close()
def scan(p):
    c = sqlite3.connect(f'file:{p}?mode=ro', uri=True); s = time.perf_counter(); n = 0
    for b in big:
        n += len(c.execute('select lc.content from line l join line_content lc on lc.id = l.id where l.bookId = ? order by l.lineIndex', (b,)).fetchall())
        c.execute('select count(*) from link where sourceBookId = ?', (b,)).fetchone()
    c.close(); return (time.perf_counter() - s) * 1000, n
out = {'A': {'cold': [], 'warm': []}, 'B': {'cold': [], 'warm': []}}
for r in range(R):
    for k, p in ([('A', A), ('B', B)] if r % 2 == 0 else [('B', B), ('A', A)]):
        drop(p); out[k]['cold'].append(scan(p)[0]); out[k]['warm'].append(scan(p)[0])
print('books', big)
for k in out:
    for m in out[k]: print(k, m, 'median', round(statistics.median(out[k][m]), 1), 'min', round(min(out[k][m]), 1), 'max', round(max(out[k][m]), 1))
