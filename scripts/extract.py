# Extract Meiri (Sefaria) + Bavli lines, and existing Gemara->Meiri COMMENTARY links, from an Otzaria seforim.db
import sqlite3,sys,json,zstandard,collections
db,out=sys.argv[1],sys.argv[2]
c=sqlite3.connect(f'file:{db}?mode=ro',uri=True)
d=zstandard.ZstdCompressionDict(c.execute('select dict from zstd_dict').fetchone()[0])
dec=zstandard.ZstdDecompressor(dict_data=d)
def txt(b):
    if isinstance(b,str): return b
    return dec.decompress(b,max_output_size=1<<22).decode('utf-8')
books=c.execute("select id,title from book where title like 'מאירי על %' and sourceId=1 order by id").fetchall()
res={}
for mb,mt in books:
    g=mt.replace('מאירי על ','')
    r=c.execute("select id from book where title=? and sourceId=1",(g,)).fetchone()
    if not r: continue
    gb=r[0]
    def lines(b):
        return [dict(id=i,idx=x,ref=h,text=txt(t)) for i,x,h,t in c.execute("select l.id,l.lineIndex,l.heRef,lc.content from line l join line_content lc on lc.id=l.id where l.bookId=? order by l.lineIndex",(b,))]
    ML=lines(mb); GL=lines(gb)
    gidx={l['idx']:l['id'] for l in GL}
    links=collections.defaultdict(set)
    for lid,s,t,sl,tl in c.execute("select id,sourceBookId,targetBookId,sourceLineId,targetLineId from link where ((sourceBookId=? and targetBookId=?) or (sourceBookId=? and targetBookId=?))",(gb,mb,mb,gb)):
        gline,mline=(sl,tl) if s==gb else (tl,sl)
        gside=0 if s==gb else 1
        segs={gline}
        rr=c.execute("select endLineIndex from link_range where linkId=? and side=?",(lid,gside)).fetchone()
        if rr:
            st=[l['idx'] for l in GL if l['id']==gline][0]
            segs={gidx[i] for i in range(st,rr[0]+1) if i in gidx}
        links[mline]|=segs
    res[g]=dict(meiri=ML,gemara=GL,links={k:sorted(v) for k,v in links.items()})
    print(g,len(ML),len(GL),len(links),flush=True)
json.dump(res,open(out,'w'),ensure_ascii=False)
