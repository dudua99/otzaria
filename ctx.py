import sqlite3, re, html, zstandard, sys
db = sqlite3.connect('file:/root/lib42/seforim.db?mode=ro', uri=True)
d = zstandard.ZstdCompressionDict(db.execute('select dict from zstd_dict').fetchone()[0]); dec = zstandard.ZstdDecompressor(dict_data=d)
TAG = re.compile(r'<[^>]+>'); NK = re.compile('[֑-ׇ]')
def txt(c):
    t = dec.decompress(c).decode() if isinstance(c, bytes) else (c or '')
    return NK.sub('', html.unescape(TAG.sub('', t)))
title, lo, hi = sys.argv[1], int(sys.argv[2]), int(sys.argv[3])
bid = db.execute("select id from book where title=?", (title,)).fetchone()[0]
for lid, idx, ref, c in db.execute('select l.id,l.lineIndex,l.heRef,c.content from line l left join line_content c on c.id=l.id where l.bookId=? and l.lineIndex between ? and ? order by l.lineIndex', (bid, lo, hi)):
    links = db.execute("select l.id, sl.lineIndex, sl.heRef, b.title, ct.name from link l join connection_type ct on ct.id=l.connectionTypeId join line sl on sl.id=l.sourceLineId join book b on b.id=l.sourceBookId where l.targetLineId=? and ct.name='COMMENTARY'", (lid,)).fetchall()
    cov = db.execute("select c.linkId, ct.name from link_coverage c join link l on l.id=c.linkId join connection_type ct on ct.id=l.connectionTypeId where c.lineId=?", (lid,)).fetchall()
    rng = db.execute("select r.linkId, r.side, r.endLineIndex from link_range r join link l on l.id=r.linkId where l.targetLineId=?", (lid,)).fetchall()
    t = txt(c)
    print(f"#{idx} id={lid} ref={ref} links={[(x[0],x[1],x[2]) for x in links]} cov={cov} range={rng}\n    {t[:160]}")
