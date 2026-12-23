import json,re,collections,csv,glob,sys
sys.path.insert(0,'/tmp/l42/w')
from db import *
exec(open('/tmp/l42/w/csvana.py').read().split("def siman")[0])  # rebuild typed/blank/book_of
L=[(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק'),(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י'),(9,'ט'),(8,'ח'),(7,'ז'),(6,'ו'),(5,'ה'),(4,'ד'),(3,'ג'),(2,'ב'),(1,'א')]
def heb(n):
    s=''
    for v,ch in L:
        while n>=v: s+=ch; n-=v
    return s.replace('יה','טו').replace('יו','טז')
PART={"Orach Chayim":'אורח חיים',"Yoreh De'ah":'יורה דעה',"Yoreh Deah":'יורה דעה',"Even HaEzer":'אבן העזר',"Choshen Mishpat":'חושן משפט'}
SPECIAL={'Magen Avraham':'Orach Chayim','Eliyah Rabbah on Shulchan Arukh, Orach Chayim':'Orach Chayim','Beit Shmuel':'Even HaEzer','Chelkat Mechokek':'Even HaEzer','Urim VeTumim, Urim':'Choshen Mishpat','Urim VeTumim, Tumim':'Choshen Mishpat','Netivot HaMishpat, Beurim on Shulchan Arukh, Choshen Mishpat':'Choshen Mishpat'}
# DB books by (collectiveTitleEn, part)
dbb={}
for bid,title,en,heref in c.execute("select id,title,collectiveTitleEn,heRef from book where collectiveTitleEn is not null"):
    for p,hp in PART.items():
        if hp in (title or '') or hp.replace('חושן','חשן') in (title or '') or hp.replace('שולחן','שלחן') in (title or ''):
            dbb.setdefault((en,hp),[]).append((bid,heref))
for en,hp,bid in [('Magen Avraham','אורח חיים',3839),('Beit Shmuel','אבן העזר',3837),('Chelkat Mechokek','אבן העזר',3809),('Urim VeTumim, Urim','חושן משפט',3835),('Urim VeTumim, Tumim','חושן משפט',3836)]:
    dbb[(en,hp)]=[(bid,c.execute("select heRef from book where id=?",(bid,)).fetchone()[0])]
def dbline(depbook,ref):
    m=re.search(r' (\d+(?::\d+)+)$',ref)
    if not m: return None
    nums=[int(x) for x in m.group(1).split(':')]
    part=None
    for p in PART:
        if p in depbook: part=PART[p]
    if part is None: part=PART.get(SPECIAL.get(depbook,''),None)
    en=c.execute("select collectiveTitleEn from book where collectiveTitleEn is not null and ? like collectiveTitleEn||'%' order by length(collectiveTitleEn) desc limit 1",(depbook,)).fetchone()
    if not en or not part: return None
    for bid,heref in dbb.get((en[0],part),[]):
        for sep in (', ',',  '):
            he=heref+sep+', '.join(heb(n) for n in nums)
            r=c.execute("select id from line where bookId=? and heRef=?",(bid,he)).fetchone()
            if r: return bid,r[0]
    return None
def cites(text,n):
    t=re.sub(r'<[^>]+>','',text).replace('״','"').replace('׳',"'")
    h=heb(n)
    g = h+"'" if len(h)==1 else h[:-1]+'"'+h[-1]
    g2 = '"'+h if len(h)==1 else h[:-1]+'"'+h[-1]
    pats=['סעיף '+g,'סעיף '+h,"סעי' "+g,'ס'+g2,'סעיף '+g.replace("'",'')]
    return any(p in t for p in pats)
def seif(ref):
    m=re.search(r' \d+:(\d+)$',ref); return int(m.group(1)) if m else None
st=collections.Counter(); out=[]
for dep,bs in blank.items():
    t=typed.get(dep)
    if not t: continue
    ds=re.search(r' (\d+):',dep)
    if not ds: continue
    ds=int(ds.group(1))
    cand=[b for b in bs if b not in t and re.search(r' (\d+):\d+$',b) and int(re.search(r' (\d+):\d+$',b).group(1))==ds]
    if not cand: continue
    loc=dbline(book_of[dep],dep)
    if not loc: st['unmapped']+=1; continue
    text=txt(loc[1]) or ''
    for b in cand:
        s=seif(b); ci=cites(text,s) if s else None
        st['blank_cited' if ci else 'blank_not_cited']+=1
        out.append((dep,b,sorted(t),ci,loc))
    for h in t:
        s=seif(h)
        if s: st['typed_cited' if cites(text,s) else 'typed_not_cited']+=1
print(dict(st))
json.dump(out,open('/tmp/l42/w/blank_rows.json','w'),ensure_ascii=False)
