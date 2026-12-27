import sqlite3,zstandard,sys
c=sqlite3.connect('/tmp/lib44/seforim.db')
dicts={r[0]:zstandard.ZstdCompressionDict(r[1]) for r in c.execute("select id,dict from zstd_dict")}
print("dicts",list(dicts), file=sys.stderr)
def dec(b):
    for d in [None]+list(dicts.values()):
        try:
            dd=zstandard.ZstdDecompressor(dict_data=d) if d else zstandard.ZstdDecompressor()
            return dd.decompress(b, max_output_size=10**7).decode()
        except Exception as e: pass
    return None
book=int(sys.argv[1])
out=open(sys.argv[2],'w')
for lid,idx,b in c.execute("select l.id,l.lineIndex,lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by lineIndex",(book,)):
    t=dec(b) if isinstance(b,bytes) else b
    out.write(f"{idx}\t{t!r}\n")
