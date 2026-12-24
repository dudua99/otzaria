# Writes the raw pages of each named b-tree (table/index) of a SQLite file to <out>/<name>.pages
import sqlite3, sys, os
path, out = sys.argv[1], sys.argv[2]; names = sys.argv[3:]
db = sqlite3.connect('file:%s?mode=ro' % path, uri=True)
ps = db.execute('pragma page_size').fetchone()[0]
os.makedirs(out, exist_ok=True)
with open(path, 'rb') as f:
    for n in names:
        pages = [r[0] for r in db.execute('select pageno from dbstat where name=? order by pageno', (n,))]
        with open(os.path.join(out, n + '.pages'), 'wb') as o:
            for p in pages:
                f.seek((p-1)*ps); o.write(f.read(ps))
        print(n, len(pages), len(pages)*ps)
