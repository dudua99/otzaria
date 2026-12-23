from db import *
import re, collections, json, sys
V={'א':1,'ב':2,'ג':3,'ד':4,'ה':5,'ו':6,'ז':7,'ח':8,'ט':9,'י':10,'כ':20,'ך':20,'ל':30,'מ':40,'ם':40,'נ':50,'ן':50,'ס':60,'ע':70,'פ':80,'ף':80,'צ':90,'ץ':90,'ק':100,'ר':200,'ש':300,'ת':400}
def num(s):
    s=re.sub(r'[\"\'׳״\s]','',s or '')
    if not s or any(ch not in V for ch in s): return None
    return sum(V[ch] for ch in s)
SA=(382,383,384,385)
ITAG=re.compile(r'<i data-commentator="([^"]+)" data-order="(\d+)"')
basecache={}
def itags(lid):
    if lid not in basecache:
        t=txt(lid) or ''
        basecache[lid]={(m.group(1),int(m.group(2))) for m in ITAG.finditer(t)}
    return basecache[lid]
books=c.execute("select b.id,b.title,b.heRef,b.collectiveTitleEn from book b where exists(select 1 from alt_toc_structure s where s.bookId=b.id and s.key='Seifim') and exists(select 1 from link l where l.targetBookId=b.id and l.sourceBookId in (382,383,384,385))").fetchall()
out={}
rows_all=[]
for bid,title,heref,en in books:
    links=c.execute(f"""select l.id,l.sourceBookId,l.sourceLineId,s.heRef,s.lineIndex,t.lineIndex,coalesce(r.endLineIndex,t.lineIndex),l.baseProvenance,
       (select group_concat(label) from link_anchor a where a.linkId=l.id and a.side=0)
       from link l join connection_type ct on ct.id=l.connectionTypeId join line s on s.id=l.sourceLineId join line t on t.id=l.targetLineId
       left join link_range r on r.linkId=l.id and r.side=1
       where ct.name='COMMENTARY' and l.targetBookId=? and l.sourceBookId in (382,383,384,385)""",(bid,)).fetchall()
    byline=collections.defaultdict(list)
    for lk in links:
        for li in range(lk[5],lk[6]+1): byline[li].append(lk)
    seifleaf={}
    for li,txtleaf,ptxt in c.execute("""select l.lineIndex,tt.text,(select tt2.text from alt_toc_entry p join tocText tt2 on tt2.id=p.textId where p.id=e.parentId) from line_alt_toc a join alt_toc_structure s on s.id=a.structureId join line l on l.id=a.lineId join alt_toc_entry e on e.id=a.altTocEntryId join tocText tt on tt.id=e.textId where s.bookId=? and s.key='Seifim'""",(bid,)):
        seifleaf[li]=(txtleaf,ptxt)
    heRefs=dict(c.execute("select lineIndex,heRef from line where bookId=?",(bid,)).fetchall())
    st=collections.Counter()
    for li,lks in byline.items():
        bases={}
        for lk in lks: bases.setdefault((lk[1],lk[2]),lk)
        st['lines']+=1
        bybook=collections.defaultdict(list)
        for (bb,bl),lk in bases.items(): bybook[bb].append(lk)
        multi=any(len(v)>1 for v in bybook.values())
        if not multi: continue
        st['multi']+=1
        h=heRefs.get(li) or ''
        segs=[x.strip() for x in h[len(heref or ''):].lstrip(',').split(',')] if heref and h.startswith(heref) else []
        sk=num(segs[1]) if len(segs)>=2 else None
        siman=num(segs[0]) if segs else None
        cands=[lk for v in bybook.values() if len(v)>1 for lk in v]
        ev=[lk for lk in cands if sk is not None and en and (en,sk) in itags(lk[2])]
        anch=[lk for lk in cands if lk[8]]
        if len(ev)==1: st['itag_unique']+=1
        elif len(ev)==0: st['itag_none']+=1
        else: st['itag_multi']+=1
        if len(anch)==1: st['anchor_unique']+=1
        leaf=seifleaf.get(li)
        rows_all.append(dict(book=bid,title=title,li=li,heRef=h,siman=siman,sk=sk,leaf=leaf[0] if leaf else None,
            cands=[(lk[0],lk[3],lk[7],lk[8],(en,sk) in itags(lk[2]) if en and sk else None) for lk in cands]))
    out[bid]=(title,dict(st))
    print(bid,title,en,dict(st),flush=True)
json.dump(rows_all,open('multi.json','w'),ensure_ascii=False)
