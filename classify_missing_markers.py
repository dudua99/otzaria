import sqlite3, zstandard, re, collections, json, sys, random
db=sqlite3.connect(sys.argv[1])
d=db.execute("select dict from zstd_dict").fetchone()[0]
dc=zstandard.ZstdDecompressor(dict_data=zstandard.ZstdCompressionDict(d))
def lines(bid):
    return {i:(lid,dc.decompress(c,max_output_size=10**7).decode()) for lid,i,c in db.execute("select l.id,l.lineIndex,c.content from line l join line_content c on c.id=l.id where l.bookId=?",(bid,))}
SA=lines(383)
NIK=re.compile(r"[\u0591-\u05C7]")
TAG=re.compile(r"<[^>]+>")
def vis(h): return TAG.sub("",h)
def words(t):
    t=NIK.sub("",t)
    t=re.sub(r"[^\u05d0-\u05ea'\"׳״ ]"," ",t)
    return [w for w in t.split() if w]
def norm(w): return re.sub(r"['\"׳״]","",w).translate(str.maketrans("ךםןףץ","כמנפצ"))
def defective(w): return re.sub(r"[וי]","",w)
def weq(a,b):  # a = DH word, b = SA word
    na,nb=norm(a),norm(b)
    if na==nb: return 'exact'
    if re.search(r"['׳]$",b) and len(nb)>=2 and na.startswith(nb): return 'geresh'
    if re.search(r"['׳]$",a) and len(na)>=2 and nb.startswith(na): return 'geresh'
    if defective(na)==defective(nb) and len(defective(na))>=2: return 'male'
    return None
def find(dh,sa):
    res=[]
    for s in range(len(sa)-len(dh)+1):
        kinds=set()
        for k,w in enumerate(dh):
            e=weq(w,sa[s+k])
            if e is None: break
            kinds.add(e)
        else: res.append((s,kinds))
    return res
out=collections.Counter(); rows=[]
for cid in (7919,5966):
    C=lines(cid)
    q=db.execute("select l.id, sl.lineIndex, tl.lineIndex, exists(select 1 from link_anchor la where la.linkId=l.id and la.side=0) from link l join line sl on sl.id=l.sourceLineId join line tl on tl.id=l.targetLineId where l.sourceBookId=383 and l.targetBookId=? and l.connectionTypeId=1",(cid,)).fetchall()
    for lid,si,ti,anch in q:
        ctext=C[ti][1]
        m=re.match(r"\s*<b>(.*?)</b>",ctext)
        if not m: reason='noDH'
        else:
            dhw=words(vis(m.group(1)))
            while dhw and norm(dhw[-1]) in ('וכו','כו','וגו'): dhw.pop()
            saw=words(vis(SA[si][1]))
            if not dhw: reason='noDH'
            else:
                f=find(dhw,saw)
                if len(f)==1: reason='unique:'+('+'.join(sorted(f[0][1])))
                elif len(f)>1: reason='ambiguous'
                else:
                    # partial: first 3 words
                    f3=find(dhw[:3],saw) if len(dhw)>3 else []
                    reason='prefix3' if len(f3)==1 else 'notfound'
        out[(cid,anch,reason)]+=1
        rows.append((cid,lid,si,ti,anch,reason))
for k in sorted(out): print(k,out[k])
json.dump(rows,open(sys.argv[2],'w'))
