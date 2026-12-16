import sqlite3, sys
con = sqlite3.connect(f"file:{sys.argv[1]}?mode=ro", uri=True)
for (t,) in con.execute("select name from sqlite_master where type='table' order by name"):
    n = con.execute(f'select count(*) from "{t}"').fetchone()[0]
    cols = [r[1] for r in con.execute(f'pragma table_info("{t}")')]
    print(f"{t}\t{n}\t{','.join(cols)}")
