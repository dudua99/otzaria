import sqlite3, zstandard, sys, os
db=sys.argv[1]; out=sys.argv[2]
c=sqlite3.connect(f'file:{db}?mode=ro',uri=True)
dicts={}
for (d,) in c.execute('select dict from zstd_dict'):
    zd=zstandard.ZstdCompressionDict(d); dicts[zd.dict_id()]=zstandard.ZstdDecompressor(dict_data=zd)
plain=zstandard.ZstdDecompressor()
total=0; n=0; order=[]
for bid,title,oi in c.execute('select id,title,orderIndex from book order by orderIndex,id').fetchall():
    parts=[]
    for (blob,) in c.execute('select lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by l.lineIndex',(bid,)):
        if isinstance(blob,str): parts.append(blob); continue
        if blob[:4]==b'\x28\xb5\x2f\xfd':
            did=zstandard.get_frame_parameters(blob).dict_id
            dec=dicts.get(did,plain)
            parts.append(dec.decompress(blob, max_output_size=16<<20).decode('utf-8','replace'))
        else: parts.append(blob.decode('utf-8','replace'))
    b='\n'.join(parts).encode()
    open(os.path.join(out,f'{bid}.txt'),'wb').write(b); total+=len(b); n+=1; order.append(f'{bid}\t{title}')
open(os.path.join(out,'ORDER.tsv'),'w').write('\n'.join(order))
print('books',n,'bytes',total)
