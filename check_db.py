# Checks a SeforimLibrary DB (seforim.db) for the book; usage: python3 check_db.py seforim.db
import sqlite3, sys, zstandard
c = sqlite3.connect(f"file:{sys.argv[1]}?mode=ro", uri=True)
b = c.execute("select id,categoryId,sourceId,title,totalLines from book where title='קונטרס ההתפעלות'").fetchone()
print(b)
cat, path = b[1], []
while cat:
    r = c.execute("select id,parentId,title from category where id=?", (cat,)).fetchone()
    path.append(r[2]); cat = r[1]
print(" > ".join(reversed(path)), c.execute("select name from source where id=?", (b[2],)).fetchone())
print(c.execute("select a.name from book_author ba join author a on a.id=ba.authorId where ba.bookId=?", (b[0],)).fetchall())
print(c.execute("select versionTitle, versionSource from book_version where bookId=?", (b[0],)).fetchall())
z = zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(c.execute("select dict from zstd_dict").fetchone()[0]))
for i, x in c.execute("select l.lineIndex, lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by l.lineIndex limit 6", (b[0],)):
    print(i, (z.decompress(x).decode() if isinstance(x, bytes) else x)[:80])
print("chars", c.execute("select sum(charCount) from line where bookId=?", (b[0],)).fetchone())
