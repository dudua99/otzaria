import sqlite3, zstandard, sys, os
src = sqlite3.connect('file:/tmp/w/db/seforim.db?mode=ro', uri=True)
out = '/tmp/w/h/small.db'
if os.path.exists(out): os.remove(out)
dst = sqlite3.connect(out)
dst.executescript('''
CREATE TABLE source(id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE connection_type(id INTEGER PRIMARY KEY, name TEXT);
CREATE TABLE book(id INTEGER PRIMARY KEY, title TEXT, sourceId INTEGER);
CREATE TABLE line(id INTEGER PRIMARY KEY, bookId INTEGER, lineIndex INTEGER, heRef TEXT, content TEXT);
CREATE TABLE link(id INTEGER PRIMARY KEY, sourceBookId INTEGER, targetBookId INTEGER, sourceLineId INTEGER, targetLineId INTEGER, connectionTypeId INTEGER);
CREATE INDEX idx_link_target_book ON link(targetBookId);
CREATE TABLE link_anchor(linkId INTEGER, side INTEGER, charStart INTEGER, charEnd INTEGER, label TEXT, PRIMARY KEY(linkId, side, charStart));
CREATE TABLE link_range(linkId INTEGER, side INTEGER, a, b);
CREATE TABLE link_coverage(linkId INTEGER, side INTEGER, a, b);
CREATE TABLE link_suppressed_side(linkId INTEGER, side INTEGER, reasonMask INTEGER);
CREATE TABLE ref_anchor(linkId INTEGER, side INTEGER, charStart INTEGER, charEnd INTEGER, label TEXT);
''')
dicts = {r[0]: r[1] for r in src.execute('select id, dict from zstd_dict')}
dctx = {k: zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(v)) for k, v in dicts.items()}
def dec(b):
    if isinstance(b, str): return b
    fid = zstandard.get_frame_parameters(b).dict_id
    return dctx[fid].decompress(b).decode('utf-8')
dst.executemany('insert into source values(?,?)', src.execute('select id,name from source'))
dst.executemany('insert into connection_type values(?,?)', src.execute('select id,name from connection_type'))
pairs = [("יכין *", "משנה *", None), ("ביאור הלכה", "שולחן ערוך, אורח חיים", "Sefaria"), ("מנחת חינוך", "ספר החינוך", "Sefaria")]
books = set(); links = []
for cg, bg, sname in pairs:
    q = '''select l.id, l.sourceBookId, l.targetBookId, l.sourceLineId, l.targetLineId, l.connectionTypeId
           from book cb join link l on l.targetBookId = cb.id join book bb on bb.id = l.sourceBookId
           join connection_type ct on ct.id = l.connectionTypeId
           where ct.name='COMMENTARY' and cb.title glob ? and bb.title glob ?
           and (? is null or (bb.sourceId = cb.sourceId and cb.sourceId = (select id from source where name = ?)))'''
    rows = src.execute(q, (cg, bg, sname, sname)).fetchall()
    print(cg, len(rows))
    links += rows
    for r in rows: books.add(r[1]); books.add(r[2])
dst.executemany('insert or ignore into link values(?,?,?,?,?,?)', links)
for b in books:
    dst.execute('insert into book values(?,?,?)', src.execute('select id,title,sourceId from book where id=?', (b,)).fetchone())
    for (i, li, h, c) in src.execute('select l.id,l.lineIndex,l.heRef,lc.content from line l join line_content lc on lc.id=l.id where l.bookId=?', (b,)):
        dst.execute('insert into line values(?,?,?,?,?)', (i, b, li, h, dec(c)))
ids = [r[0] for r in links]
# schema of side tables in source
for t in ('link_range', 'link_coverage', 'link_suppressed_side'):
    print(t, src.execute(f'pragma table_info({t})').fetchall())
for t, cols in (('link_range', 'linkId, side'), ('link_coverage', 'linkId, side'), ('link_suppressed_side', 'linkId, side, reasonMask')):
    for k in range(0, len(ids), 500):
        ch = ids[k:k+500]
        rs = src.execute(f'select {cols} from {t} where linkId in ({",".join("?"*len(ch))})', ch).fetchall()
        if t == 'link_suppressed_side': dst.executemany(f'insert into {t}(linkId,side,reasonMask) values(?,?,?)', rs)
        else: dst.executemany(f'insert into {t}(linkId,side) values(?,?)', rs)
# released anchors (for comparing the harness against the release)
dst.execute('create table released_anchor(linkId INTEGER, side INTEGER, charStart INTEGER, charEnd INTEGER, label TEXT)')
for k in range(0, len(ids), 500):
    ch = ids[k:k+500]
    dst.executemany('insert into released_anchor values(?,?,?,?,?)', src.execute(f'select linkId,side,charStart,charEnd,label from link_anchor where side=0 and linkId in ({",".join("?"*len(ch))})', ch).fetchall())
dst.commit()
print('books', len(books), 'links', len(links), 'lines', dst.execute('select count(*) from line').fetchone(), 'released anchors', dst.execute('select count(*) from released_anchor').fetchone())
