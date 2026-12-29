import sqlite3, zstandard, sys
src='/tmp/w/db/seforim.db'; dst=sys.argv[1]; books=tuple(int(x) for x in sys.argv[2].split(','))
o=sqlite3.connect(f'file:{src}?mode=ro',uri=True)
d=sqlite3.connect(dst)
need=['source','category','book','connection_type','line','link','link_anchor','link_range','link_coverage','link_suppressed_side']
for (name,sql) in o.execute("select name,sql from sqlite_master where type='table'"):
    if name in need: d.execute(sql)
d.execute('alter table line add column content TEXT')
dicts={i:zstandard.ZstdCompressionDict(b) for i,b in o.execute('select id,dict from zstd_dict')}
q=','.join('?'*len(books))
def copy(t, where, args):
    rows=o.execute(f'select * from {t} where {where}',args).fetchall()
    if rows: d.executemany(f'insert or ignore into {t} values ({",".join("?"*len(rows[0]))})',rows)
    return len(rows)
copy('source','1',()); copy('category','1',()); copy('connection_type','1',())
copy('book',f'id in ({q})',books)
cols=[r[1] for r in o.execute('pragma table_info(line)')]
n=0
for row in o.execute(f'select l.*, c.content from line l join line_content c on c.id=l.id where l.bookId in ({q})',books):
    c=row[-1]
    if isinstance(c,(bytes,memoryview)):
        b=bytes(c)
        did=zstandard.get_frame_parameters(b).dict_id
        dc=zstandard.ZstdDecompressor(dict_data=dicts[did]) if did else zstandard.ZstdDecompressor()
        c=dc.decompress(b).decode('utf-8')
    d.execute(f'insert into line ({",".join(cols)},content) values ({",".join("?"*(len(cols)+1))})',(*row[:-1],c)); n+=1
lk=f'sourceBookId in ({q}) and targetBookId in ({q})'
print('lines',n,'links',copy('link',lk,books+books))
for t in ['link_anchor','link_range','link_coverage','link_suppressed_side']:
    print(t,copy(t,f'linkId in (select id from link where {lk})',books+books))
d.commit()
