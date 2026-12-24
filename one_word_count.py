# דיבורים של מילה אחת בחוות דעת בלי ציון: כמה פעמים המילה בסעיף, והאם המקום מתיישב עם סדר הס"ק
import sys, re, collections, bisect
src=open('classify_missing_markers.py',encoding='utf-8').read().split("out=collections.Counter()")[0]
sys.argv=['x',sys.argv[1]]
src=src.replace("sqlite3.connect(sys.argv[1])","sqlite3.connect('file:'+sys.argv[1]+'?mode=ro',uri=True)")
exec(src)
heref={i:h for i,h in db.execute("select lineIndex,heRef from line where bookId=383")}
tsv=open('one_word.tsv','w',encoding='utf-8')
print(*["book","ref","comment_line","sa_line","dh","times","order","context"],sep='\t',file=tsv)
for cid in (7919,5966):
    C=lines(cid)
    q=db.execute("select l.id, sl.lineIndex, tl.lineIndex, (select charStart from link_anchor la where la.linkId=l.id and la.side=0) from link l join line sl on sl.id=l.sourceLineId join line tl on tl.id=l.targetLineId where l.sourceBookId=383 and l.targetBookId=? and l.connectionTypeId=1 order by tl.lineIndex",(cid,)).fetchall()
    cnt=collections.Counter(); order=collections.Counter()
    items=[]
    for lid,si,ti,cs in q:
        m=re.match(r"\s*<b>(.*?)</b>",C[ti][1])
        dhw=words(vis(m.group(1))) if m else []
        while dhw and norm(dhw[-1]) in ('וכו','כו','וגו'): dhw.pop()
        saw=words(vis(SA[si][1]))
        ex=[s for s,k in find(dhw,saw) if k<={'exact'}] if dhw else []
        anyf=[s for s,k in find(dhw,saw)] if dhw else []
        items.append((si,ti,cs,dhw,saw,ex,anyf))
    for i,(si,ti,cs,dhw,saw,ex,anyf) in enumerate(items):
        if len(dhw)!=1 or cs is not None: continue
        f=ex or anyf
        t='once' if len(f)==1 else ('many' if len(f)>1 else 'none')
        cnt[(t,'exact' if ex else 'variant')]+=1
        o='-'
        if len(f)==1:
            # שכנים באותה שורת שו"ע שהמקום שלהם ידוע
            lo=[max(x[5]) if False else x[5][0] for x in items[:i] if x[0]==si and len(x[5])==1]
            hi=[x[5][0] for x in items[i+1:] if x[0]==si and len(x[5])==1]
            ok=(not lo or lo[-1]<=f[0]) and (not hi or f[0]<=hi[0])
            o='ok' if (lo or hi) and ok else ('alone' if not(lo or hi) else 'bad')
            order[o]+=1
        ctx=' '.join(saw[max(0,f[0]-4):f[0]+5]) if f else ''
        print(cid,heref.get(si) or si,ti,si,' '.join(dhw),len(f),o,ctx,sep='\t',file=tsv)
    print(cid,len(items),dict(cnt),'סדר:',dict(order))
