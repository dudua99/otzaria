import sqlite3, zstandard, json, sys
db = sqlite3.connect(sys.argv[1]); out = sys.argv[2]
d = db.execute("select dict from zstd_dict").fetchone()[0]
dc = zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(d))
def text(bid):
    rows = db.execute("select c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex", (bid,)).fetchall()
    res=[]
    for (c,) in rows:
        b = c if isinstance(c,bytes) else c.encode('latin1') if False else c
        if isinstance(b,str): b=b.encode('utf-8','surrogateescape')
        res.append(dc.decompress(b, max_output_size=10_000_000).decode('utf-8'))
    return res
books = {384:'שולחן ערוך, אבן העזר',3809:'חלקת מחוקק',3837:'בית שמואל',3847:'באר הגולה על שולחן ערוך אבן העזר'}
data = {'texts':{}, 'links':[]}
for bid,t in books.items(): data['texts'][t]=text(bid)
for t,bid in [(v,k) for k,v in books.items() if k!=384]:
    for s,tg in db.execute("select sl.lineIndex, l.targetLineIndex from link l join line sl on sl.id=l.sourceLineId where l.sourceBookId=384 and l.targetBookId=? and l.connectionTypeId=1 order by sl.lineIndex, l.targetLineIndex",(bid,)):
        data['links'].append([s,t,tg])
json.dump(data, open(out,'w'), ensure_ascii=False)
print({k:len(v) for k,v in data['texts'].items()}, len(data['links']))
