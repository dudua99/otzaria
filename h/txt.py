import sqlite3,zstandard,re
c=sqlite3.connect('/tmp/w/data/v44.db')
dct=zstandard.ZstdCompressionDict(c.execute('select dict from zstd_dict ').fetchone()[0])
dz=zstandard.ZstdDecompressor(dict_data=dct)
def text(lid):
    r=c.execute('select content from line_content where id=?',(lid,)).fetchone()
    if not r: return ''
    b=r[0]
    try: s=dz.decompress(b,max_output_size=10**7).decode()
    except Exception:
        s=zstandard.ZstdDecompressor().decompress(b,max_output_size=10**7).decode()
    return re.sub(r'<[^>]+>','',s)
