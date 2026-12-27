import sqlite3, zstandard as z
c=sqlite3.connect('file:/home/user/data/seforim.db?mode=ro',uri=True)
_d=c.execute("select * from zstd_dict").fetchone()
_dict=[x for x in _d if isinstance(x,bytes)][0]
_dd=z.ZstdDecompressor(dict_data=z.ZstdCompressionDict(_dict))
def dec(b):
    if b is None or isinstance(b,str): return b
    return _dd.decompress(b).decode('utf-8')
def txt(lid):
    r=c.execute("select content from line_content where id=?",(lid,)).fetchone()
    return dec(r[0]) if r else None
