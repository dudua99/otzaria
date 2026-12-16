"""Compare two SQLite DBs table by table. usage: cmpdb.py v1.db v2.db out.tsv
For every table: row counts, rows only in v1, rows only in v2, rows with same PK but differing columns.
Writes every differing row (PK + changed columns) to out.tsv (capped per table)."""
import sqlite3, sys
a, b, out = sys.argv[1:4]
SKIP = set(sys.argv[4].split(",")) if len(sys.argv) > 4 else set()
con = sqlite3.connect(f"file:{a}?mode=ro", uri=True)
con.execute(f"ATTACH 'file:{b}?mode=ro' AS v2")
con.execute("PRAGMA temp_store=FILE")
q = lambda s, p=(): con.execute(s, p).fetchall()
t1 = {r[0] for r in q("select name from main.sqlite_master where type='table'")}
t2 = {r[0] for r in q("select name from v2.sqlite_master where type='table'")}
f = open(out, "w")
print("tables only in v1:", sorted(t1 - t2)); print("tables only in v2:", sorted(t2 - t1))
for t in sorted(t1 & t2):
    if t in SKIP:
        print(f"{t}\tSKIPPED (compared by contentcmp.py)"); continue
    cols = [r[1] for r in q(f'pragma main.table_info("{t}")')]
    cols2 = [r[1] for r in q(f'pragma v2.table_info("{t}")')]
    if cols != cols2:
        print(f"{t}: COLUMNS DIFFER {cols} vs {cols2}"); continue
    pk = [r[1] for r in sorted(q(f'pragma main.table_info("{t}")'), key=lambda r: r[5]) if r[5] > 0]
    n1 = q(f'select count(*) from main."{t}"')[0][0]; n2 = q(f'select count(*) from v2."{t}"')[0][0]
    if not pk:
        cl = ",".join(f'"{c}"' for c in cols)
        o1 = q(f'select count(*) from (select {cl} from main."{t}" except select {cl} from v2."{t}")')[0][0]
        o2 = q(f'select count(*) from (select {cl} from v2."{t}" except select {cl} from main."{t}")')[0][0]
        print(f"{t}\trows {n1}->{n2}\tonly_v1 {o1}\tonly_v2 {o2}\t(no pk, set compare)")
        if o1 or o2:
            for side, x, y in (("only_v1", "main", "v2"), ("only_v2", "v2", "main")):
                for r in q(f'select {cl} from {x}."{t}" except select {cl} from {y}."{t}"'):
                    f.write(f"{t}\t{side}\t{r!r}\n")
        continue
    on = " and ".join(f'x."{c}" = y."{c}"' for c in pk)
    nonpk = [c for c in cols if c not in pk]
    o1 = q(f'select count(*) from main."{t}" x where not exists (select 1 from v2."{t}" y where {on})')[0][0]
    o2 = q(f'select count(*) from v2."{t}" y where not exists (select 1 from main."{t}" x where {on})')[0][0]
    ch = 0
    if nonpk:
        diff = " or ".join(f'x."{c}" is not y."{c}"' for c in nonpk)
        pkl = ",".join(f'x."{c}"' for c in pk)
        rows = q(f'select {pkl}, {",".join(f"x.\"{c}\", y.\"{c}\"" for c in nonpk)} from main."{t}" x join v2."{t}" y on {on} where {diff}')
        ch = len(rows)
        for r in rows:
            k = r[:len(pk)]; rest = r[len(pk):]
            chg = {nonpk[i]: (rest[2*i], rest[2*i+1]) for i in range(len(nonpk)) if rest[2*i] != rest[2*i+1]}
            f.write(f"{t}\tchanged\t{dict(zip(pk, k))!r}\t{chg!r}\n")
    for side, x, y, al, bl in (("only_v1", "main", "v2", "x", "y"), ("only_v2", "v2", "main", "y", "x")):
        if (o1 if side == "only_v1" else o2):
            on2 = " and ".join(f'{al}."{c}" = {bl}."{c}"' for c in pk)
            for r in q(f'select * from {x}."{t}" {al} where not exists (select 1 from {y}."{t}" {bl} where {on2})'):
                f.write(f"{t}\t{side}\t{r!r}\n")
    print(f"{t}\trows {n1}->{n2}\tonly_v1 {o1}\tonly_v2 {o2}\tchanged {ch}", flush=True)
