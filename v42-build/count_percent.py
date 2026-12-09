import sqlite3, zstandard, re, sys
db = sqlite3.connect('file:%s?mode=ro' % sys.argv[1], uri=True)
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0]); dec = zstandard.ZstdDecompressor(dict_data=d)
def txt(c): return dec.decompress(c).decode() if isinstance(c, bytes) else (c or '')
R = re.compile(r'(?<=[\[(])%(?=[א-ת])')
for bid, title in db.execute("select id,title from book where title='בית יוסף'"):
    print('book', bid, title)
    n=l=0; parts={}
    for lid, c, href in db.execute('select l.id,c.content,l.heRef from line l join line_content c on c.id=l.id where l.bookId=?', (bid,)):
        k = len(R.findall(txt(c)))
        if k: n+=k; l+=1; p=(href or '').split(' ')[2] if href else ''; parts[p]=parts.get(p,0)+1
    print(' main: lines', l, "stray %", n, parts)
    for vid, vt, hc in db.execute('select id,versionTitle,hasContent from book_version where bookId=?', (bid,)):
        tot, nul, pl, pn = 0,0,0,0
        for c, in db.execute('select v.content from version_line v where v.versionId=?', (vid,)):
            tot+=1
            if c is None: nul+=1; continue
            k=len(R.findall(txt(c)))
            if k: pl+=1; pn+=k
        print(' edition', vid, vt, 'hasContent', hc, 'rows', tot, 'NULL', nul, 'with stray %', pl, pn)
