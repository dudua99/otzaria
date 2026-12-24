"""Per-table content hashes of a SQLite library: rows in natural order (rowid or PRIMARY KEY; VACUUM INTO keeps rowids, checked separately) + schema + pragmas.
usage: tabhash.py a.db [b.db]  -> prints differences"""
import sqlite3, hashlib, sys, json
def h(path):
    c = sqlite3.connect(f'file:{path}?mode=ro', uri=True)
    out = {}
    for p in ('user_version', 'application_id', 'page_size', 'encoding', 'auto_vacuum', 'journal_mode'):
        out['pragma.' + p] = str(c.execute(f'pragma {p}').fetchone()[0])
    out['schema'] = hashlib.sha256('\n'.join(sorted((r[0] or '') for r in c.execute("select sql from sqlite_master where name not like 'sqlite_autoindex%'"))).encode()).hexdigest()
    for (t,) in c.execute("select name from sqlite_master where type='table' and name not like 'sqlite_stat%' order by name").fetchall():
        cols = [r[1] for r in c.execute(f'pragma table_info("{t}")')]
        ob = ','.join(f'"{x}"' for x in cols)
        m = hashlib.sha256(); n = 0
        for row in c.execute(f'select {ob} from "{t}"'):   # natural order: rowid / primary key
            m.update(repr(row).encode()); n += 1
        out['table.' + t] = f'{n}:{m.hexdigest()[:16]}'
    return out
a = h(sys.argv[1])
if len(sys.argv) == 2:
    print(json.dumps(a, indent=0)); sys.exit()
b = h(sys.argv[2]); diff = {k: (a.get(k), b.get(k)) for k in sorted(set(a) | set(b)) if a.get(k) != b.get(k)}
print(json.dumps({'keys': len(a), 'differences': diff}, ensure_ascii=False, indent=1))
