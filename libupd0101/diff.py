import sqlite3,sys,zstandard as zs
def mk(c):
    d=zs.ZstdCompressionDict(c.execute('select dict from zstd_dict').fetchone()[0]);return zs.ZstdDecompressor(dict_data=d)

o=sqlite3.connect('/tmp/lib/v44.db'); n=sqlite3.connect('/tmp/lib/v45.db')
DZ={}
def dec(c,x):
    if isinstance(x,str): return x
    if id(c) not in DZ: DZ[id(c)]=mk(c)
    return DZ[id(c)].decompress(x,max_output_size=1<<22).decode()
def lines(c,b): return [dec(c,r[0]) for r in c.execute("select lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by l.lineIndex",(b,))]
for b in map(int,sys.argv[1:]):
    a=lines(o,b); z=lines(n,b)
    i=next((k for k in range(min(len(a),len(z))) if a[k]!=z[k]),None)
    print(b,len(a),len(z),'first diff',i, type(a[0]).__name__)
    if i is not None:
        print('  old',i,repr(a[i][:100])); print('  new',i,repr(z[i][:100]))
        # where old line i+5.. lands in new
        for k in (i+5, len(a)//2, len(a)-3):
            if k<len(a):
                try: print('  old',k,'->new',z.index(a[k]), repr(a[k][:60]))
                except ValueError: print('  old',k,'-> NOT FOUND', repr(a[k][:60]))
