import sqlite3, zstandard, sys
db = sqlite3.connect('/tmp/lib/seforim.db')
dicts = {i: zstandard.ZstdCompressionDict(d) for i, d in db.execute('select id, dict from zstd_dict')}
_dctx = {}
def text(blob):
    if blob is None: return None
    if isinstance(blob, str): return blob
    for i, d in dicts.items():
        try:
            dc = _dctx.setdefault(i, zstandard.ZstdDecompressor(dict_data=d))
            return dc.decompress(blob, max_output_size=10_000_000).decode('utf-8')
        except Exception:
            continue
    try:
        return zstandard.ZstdDecompressor().decompress(blob, max_output_size=10_000_000).decode()
    except Exception as e:
        return '<?%s>' % e
def lines(book):
    return [(i, ref, text(c)) for i, ref, c in db.execute('select l.lineIndex, l.heRef, c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex', (book,))]
