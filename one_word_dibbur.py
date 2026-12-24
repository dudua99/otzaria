import sys,re,random,collections
src=open('one.py',encoding='utf-8').read()
a=src.split("tsv=open(")[0]
exec(a)
import csv
NAMES={7919:'ביאורים',5966:'חידושים'}
out=[];samp=[]
for cid in (7919,5966):
    C=lines(cid)
    q=db.execute("select l.id, sl.lineIndex, tl.lineIndex, (select charStart from link_anchor la where la.linkId=l.id and la.side=0) from link l join line sl on sl.id=l.sourceLineId join line tl on tl.id=l.targetLineId where l.sourceBookId=383 and l.targetBookId=? and l.connectionTypeId=1 order by tl.lineIndex",(cid,)).fetchall()
    items=[]
    for lid,si,ti,cs in q:
        m=re.match(r"\s*<b>(.*?)</b>",C[ti][1])
        dhw=words(vis(m.group(1))) if m else []
        while dhw and norm(dhw[-1]) in ('וכו','כו','וגו'): dhw.pop()
        saw=words(vis(SA[si][1])); f=find(dhw,saw) if dhw else []
        ex=[s for s,k in f if k<={'exact'}]
        items.append((si,ti,cs,dhw,saw,ex,[s for s,k in f]))
    for i,(si,ti,cs,dhw,saw,ex,anyf) in enumerate(items):
        if len(dhw)!=1 or cs is not None: continue
        f=ex or anyf
        st='לא נמצא בסעיף' if not f else ('מופיע כמה פעמים' if len(f)>1 else 'פעם אחת')
        if len(f)==1:
            lo=[x[5][0] for x in items[:i] if x[0]==si and len(x[5])==1]
            hi=[x[5][0] for x in items[i+1:] if x[0]==si and len(x[5])==1]
            if (lo and lo[-1]>f[0]) or (hi and f[0]>hi[0]): st='פעם אחת, לא לפי סדר הס"ק'
        ctx=' ‖ '.join(' '.join(saw[max(0,p-4):p]+['['+saw[p]+']']+saw[p+1:p+5]) for p in f)
        ref=(heref.get(si) or str(si)).replace('שולחן ערוך, יורה דעה, ','')
        com=re.sub(r'\s+',' ',vis(C[ti][1]))
        out.append((st,NAMES[cid],ref,dhw[0],len(f),ctx,ti,si))
        samp.append((st,ref,dhw[0],ctx,com[:230]))
o={'פעם אחת':0,'פעם אחת, לא לפי סדר הס"ק':1,'מופיע כמה פעמים':2,'לא נמצא בסעיף':3}
out.sort(key=lambda r:(o[r[0]],r[1],r[6]))
with open('one_word_dibbur.tsv','w',encoding='utf-8',newline='\n') as fh:
    print(*['מצב','ספר','סימן וסעיף','דיבור המתחיל','כמה פעמים בסעיף','המקום בשו"ע','שורה בחוות דעת','שורה בשו"ע'],sep='\t',file=fh)
    for r in out: print(*[str(x).replace('"',"״") for x in r],sep='\t',file=fh)
print(collections.Counter((r[1],r[0]) for r in out)); print(collections.Counter(r[0] for r in out))
random.seed(9)
low=[s for s in samp if re.match(r'(סט|ע|פ|צ|ק|קא|קב|קג|קד|קה|קו|קז|קח|קי|קס)',s[1]) and not re.match(r'(קפ|קצ|קפ)',s[1])]
for st,n in (('פעם אחת',12),('פעם אחת, לא לפי סדר הס"ק',9)):
    print('=====',st)
    for s in random.sample([s for s in low if s[0]==st],n): print('*',s[1],'|',s[3],'\n    ',s[4])
