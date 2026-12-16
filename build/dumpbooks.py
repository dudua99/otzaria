# usage: dumpbooks.py db books48.tsv out.tsv -- lines (id, bookId, lineIndex, heRef, content) of the 48 books + 5738, raw or zstd-compressed DB
import sqlite3, sys, csv
db, bt, out = sys.argv[1:4]
con = sqlite3.connect(f"file:{db}?mode=ro", uri=True)
dec = None
if con.execute("select 1 from sqlite_master where name='zstd_dict'").fetchone():
    import zstandard
    d = con.execute("select dict from zstd_dict").fetchone()[0]
    dd = zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(d))
    dec = lambda b: dd.decompress(b).decode('utf-8') if isinstance(b, bytes) else b
titles = [r[1] for r in csv.reader(open(bt, encoding='utf-8'), delimiter='\t')][1:]
with open(out, "w", encoding="utf-8") as f:
    for t in dict.fromkeys(titles):
        for (bid,) in con.execute("select id from book where title=?", (t,)):
            for lid, li, hr, c in con.execute("select l.id, l.lineIndex, l.heRef, c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex", (bid,)):
                c = dec(c) if dec else c
                f.write(f"{t}\t{bid}\t{lid}\t{li}\t{hr}\t{(c or '').replace(chr(9),' ').replace(chr(10),' ')}\n")
