# usage: dump48.py db books48.tsv out.tsv  -- dump lines of the 48 books (by Hebrew title) from a seforim.db
import sqlite3, sys, csv
db, bt, out = sys.argv[1:4]
con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
titles = [r[1] for r in csv.reader(open(bt, encoding='utf-8'), delimiter='\t')][1:]
cols = [r[1] for r in con.execute("pragma table_info(line)")]
cc = "content" if "content" in cols else None
with open(out, "w", encoding="utf-8") as f:
    for t in titles:
        for (bid,) in con.execute("select id from book where title=?", (t,)):
            q = f"select id, lineIndex, {cc or 'NULL'} from line where bookId=? order by lineIndex"
            for lid, li, c in con.execute(q, (bid,)):
                f.write(f"{t}\t{bid}\t{lid}\t{li}\t{(c or '').replace(chr(9),' ').replace(chr(10),' ')}\n")
