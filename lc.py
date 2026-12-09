import sqlite3, sys, zstandard
db = sqlite3.connect(sys.argv[1])
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0])
dc = zstandard.ZstdDecompressor(dict_data=d)
def content(i):
    r = db.execute('select content from line_content where id=?', (i,)).fetchone()
    if r is None: return None
    c = r[0]
    return dc.decompress(c, max_output_size=10_000_000).decode('utf-8') if isinstance(c, bytes) else c
for a in sys.argv[2:]:
    print(a, repr(content(int(a))[:400]))
