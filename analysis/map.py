import json,re,collections,os,glob
from db import *
from texts import IDX
V=[(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]
def heb(n):
    s=''
    for v,ch in V:
        if v<100 and n%100 in (15,16): return s+('טו' if n%100==15 else 'טז')
        while n>=v: s+=ch; n-=v
    return s
heT={}
for t,p in IDX.items():
    d=json.load(open(p)); heT[t]=d.get('heTitle')
# also base books
for p in glob.glob('/home/user/data/sx/json/Tanakh/**/merged.json',recursive=True): pass
cand=json.load(open('/home/user/data/ev.json'))
# Tanakh-category Sefaria books
tb={}
for bid,title in c.execute("select b.id,b.title from book b join source s on s.id=b.sourceId where s.name='Sefaria'"):
    tb[title]=bid
def he_ref(ref):
    title,addr=ref.rsplit(' ',1)
    nums=[int(x) for x in addr.split('-')[0].split(':')]
    if title in heT and heT[title]:
        ht=heT[title]; pre=''
    elif ', ' in title and title.split(', ',1)[0] in heT:
        b,node=title.split(', ',1); ht=heT[b]; pre=node
    else: return None,None
    return ht, ', '.join(heb(n) for n in nums), pre
