import sqlite3, sys, zstandard, os
db = sqlite3.connect('file:/root/.cache/otzaria-real-library/v44-20261218123905/books/seforim.db?mode=ro', uri=True)
dicts = {}
for did, d in db.execute('select id, dict from zstd_dict'):
    zd = zstandard.ZstdCompressionDict(d)
    dicts[zd.dict_id()] = zd
decs = {k: zstandard.ZstdDecompressor(dict_data=v) for k, v in dicts.items()}
plain = zstandard.ZstdDecompressor()
out = sys.argv[1]
for bid in sys.argv[2:]:
    rows = db.execute('select c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex', (int(bid),))
    lines = []
    for (c,) in rows:
        if isinstance(c, bytes):
            did = zstandard.get_frame_parameters(c).dict_id
            b = (decs[did] if did else plain).decompress(c)
            s = b.decode('utf-8')
        else:
            s = c
        if s.startswith('\ufeff'): s = s[1:]
        lines.append(s)
    with open(os.path.join(out, bid + '.txt'), 'w', encoding='utf-8') as f:
        f.write('\n'.join(lines))
    print(bid, len(lines))
