import json,collections
from db import *
F=json.load(open('/home/user/data/found.json'))['found']
ev={ (e[0],e[1]):e[4] for e in json.load(open('/home/user/data/ev.json'))}
bk={}
per=collections.defaultdict(lambda:[0,set(),collections.Counter()])
for dep,base,dl,bl,ids,k in F:
    b=dep.rsplit(' ',1)[0]
    per[b][0]+=len(ids); per[b][1].add(dl); per[b][2][k]+=1
he={}
for b in per:
    lid=next(iter(per[b][1]))
    he[b]=c.execute('select b.title from line l join book b on b.id=l.bookId where l.id=?',(lid,)).fetchone()[0]
rows=sorted(per.items(),key=lambda x:-x[1][0])
tot=sum(v[0] for _,v in rows); lines=sum(len(v[1]) for _,v in rows)
out=['# lib8166 — קישורי COMMENTARY שהופכים ל-REFERENCE, לכל מפרש (v44 + ייצוא ספריא 2026-12-17)','',
 f'סה"כ: {tot} קישורים, {lines} שורות מפרש, {len(rows)} ספרים. שורות שנשארות בלי שום קישור COMMENTARY: 0.','',
 'ד"ה = שלוש-ארבע המילים הראשונות של הקטע: "בית" = נמצאות בפסוק המפורש (הבית), "מורד" = דווקא בפסוק שמורד, "אין" = באף אחד מהם (מפרשים בלי ד"ה), "שניהם" = בשניהם.','',
 '| ספר | Sefaria | קישורים | שורות | ד"ה בית | ד"ה מורד | אין | שניהם |','|---|---|---|---|---|---|---|---|']
for b,(n,ls,k) in rows:
    out.append(f'| {he[b]} | {b} | {n} | {len(ls)} | {k["dh_home"]} | {k["dh_BLANK"]} | {k["dh_none"]+k["nodh"]+k["notext"]} | {k["dh_both"]} |')
open('/home/user/data/TABLE.md','w').write('\n'.join(out)+'\n')
print(tot,lines,len(rows))
