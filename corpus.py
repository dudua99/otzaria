import sqlite3, zstandard, random, sys
c=sqlite3.connect('seforim.db')
dicts={i:zstandard.ZstdCompressionDict(d) for i,d in c.execute('select id,dict from zstd_dict')}
print('dicts',list(dicts))
dec={i:zstandard.ZstdDecompressor(dict_data=d) for i,d in dicts.items()}
plain=zstandard.ZstdDecompressor()
def un(b):
    if isinstance(b,str): return b
    for d in list(dec.values())+[plain]:
        try: return d.decompress(b).decode('utf-8')
        except Exception: pass
    return ''
big=c.execute('select bookId,sum(charCount) s from line group by bookId order by s desc limit 3').fetchall()
print('big',big)
for k,(bid,s) in enumerate(big):
    lines=[un(r[0]) for r in c.execute('select c.content from line l join line_content c on c.id=l.id where l.bookId=? order by l.lineIndex',(bid,))]
    open(f'big{k}.txt','w').write('\n'.join(lines))
    t=c.execute('select title from book where id=?',(bid,)).fetchone()[0]
    print(k,bid,len(lines),sum(map(len,lines)))
mx=c.execute('select max(id) from line').fetchone()[0]
random.seed(8514)
ids=random.sample(range(1,mx+1),120000)
out=[]
for i in range(0,len(ids),900):
    q=ids[i:i+900]
    out+= [un(r[0]) for r in c.execute(f'select content from line_content where id in ({",".join("?"*len(q))})',q)]
open('mix.txt','w').write('\n'.join(out)); print('mix',len(out),sum(map(len,out)))
long=[un(r[0]) for r in c.execute('select c.content from line l join line_content c on c.id=l.id order by l.charCount desc limit 300')]
open('long.txt','w').write('\n\u0000\n'.join(long)); print('long',len(long),max(map(len,long)))
notes=[r[0] for r in c.execute('select body from line_note limit 50000')]
open('notes.txt','w').write('\n'.join(notes)); print('notes',len(notes),sum(map(len,notes)))
