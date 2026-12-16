import sqlite3,re,collections,sys
db=sys.argv[1]
c=sqlite3.connect(f'file:{db}?mode=ro',uri=True); cur=c.cursor()
books=cur.execute("select id,title from book where title like 'מאירי על %' and sourceId=1 and title!='מאירי על תהלים'").fetchall()
def daf_of(heref):
    # 'מאירי על חולין,  עד:, ג' -> 'עד:'
    if not heref: return None
    parts=[p.strip() for p in heref.split(',')]
    return parts[1] if len(parts)>=3 else None
def seg_daf(heref):
    parts=[p.strip() for p in (heref or '').split(',')]
    return parts[1] if len(parts)>=3 else None
tot=collections.Counter()
for mb,mt in books:
    g=mt.replace('מאירי על ','')
    r=cur.execute("select id from book where title=?",(g,)).fetchone()
    if not r: continue
    gb=r[0]
    lines=cur.execute("select id,lineIndex,heRef,charCount from line where bookId=? order by lineIndex",(mb,)).fetchall()
    glines={lid:(idx,h) for lid,idx,h in cur.execute("select id,lineIndex,heRef from line where bookId=?",(gb,))}
    gdaf_first={}
    for lid,(idx,h) in sorted(glines.items(), key=lambda x:x[1][0]):
        d=seg_daf(h)
        if d and d not in gdaf_first: gdaf_first[d]=lid
    links=collections.defaultdict(set)
    for s,t in cur.execute("select sourceLineId,targetLineId from link where sourceBookId=? and targetBookId=? and connectionTypeId=1",(gb,mb)):
        links[t].add(s)
    # leave-one-out eval on linked paragraphs, and count coverage add
    content=[(lid,idx,h,cc) for lid,idx,h,cc in lines if h and daf_of(h) and 'הקדמה' not in h]
    prev_on_daf={}
    exact=same_daf=n=0; added=0; added_chars=0; nolink_noprev=0
    last=None
    for lid,idx,h,cc in content:
        d=daf_of(h)
        pred=None
        if last and last[0]==d: pred=last[1]
        elif d in gdaf_first: pred=gdaf_first[d]
        if lid in links:
            n+=1
            if pred in links[lid]: exact+=1
            if pred and seg_daf(glines[pred][1])==d and any(seg_daf(glines[x][1])==d for x in links[lid] if x in glines): same_daf+=1
            # choose first linked segment as "last" for subsequent
            tgt=min(links[lid], key=lambda x: glines.get(x,(1e9,))[0])
            last=(d,tgt)
        else:
            if pred: added+=1; added_chars+=cc
            else: nolink_noprev+=1
    tc=sum(cc for _,_,_,cc in content)
    lc=sum(cc for lid,_,_,cc in content if lid in links)
    print(f"{mt}\tpar={len(content)}\tlinked={sum(1 for x in content if x[0] in links)}\ttext%={100*lc//max(tc,1)}\tafter%={100*(lc+added_chars)//max(tc,1)}\tadded={added}\tunplaced={nolink_noprev}\tLOO exact={exact}/{n}")
