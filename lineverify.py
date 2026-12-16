import sqlite3,json,random,re,difflib,zstandard,sys
random.seed(7316)
def letters(h):
    h=re.sub(r'<a [^>]*>.*?</a>',' ',h); h=re.sub(r'<[^>]+>',' ',h); h=re.sub(r'\([א-ת]{1,3}\)',' ',h)
    h=re.sub(r'[֑-ׇ]','',h); return re.sub(r'[^א-ת]','',h)
Z=sqlite3.connect('file:/tmp/dl/kd_v3/seforim.db?mode=ro',uri=True); O=sqlite3.connect('file:/tmp/dl/ot_v43.db?mode=ro',uri=True)
dc=zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(O.execute('select dict from zstd_dict').fetchone()[0]))
def zline(b,i):
    r=Z.execute('select id,content from line where bookId=? and lineIndex=?',(b,i)).fetchone(); return r
def oline(b,i):
    r=O.execute('select l.id,c.content from line l join line_content c on c.id=l.id where l.bookId=? and l.lineIndex=?',(b,i)).fetchone()
    return (r[0],dc.decompress(r[1]).decode()) if r else None
m=json.load(open(sys.argv[1])); pairs=random.sample(sorted(m.items()),min(int(sys.argv[2]),len(m)))
tot=ok=same_lineid=0; bad=[]
for a,b in pairs:
    a=int(a); n=Z.execute('select totalLines from book where id=?',(a,)).fetchone()[0]
    for i in random.sample(range(n),min(3,n)):
        z=zline(a,i); o=oline(b,i)
        if not z or not o: continue
        za,oa=letters(z[1]),letters(o[1])
        if len(za)<40 or len(oa)<40: continue
        tot+=1
        s=1.0 if za==oa else difflib.SequenceMatcher(None,za[:2000],oa[:2000],autojunk=False).ratio()
        if s>=0.9: ok+=1
        else: bad.append((a,b,i,round(s,2)))
        same_lineid+= (z[0]==o[0])
print('pairs',len(pairs),'lines checked',tot,'same text (≥0.9)',ok,'= %.1f%%'%(100*ok/tot),'| same global line id',same_lineid)
print('mismatch samples',bad[:10])
