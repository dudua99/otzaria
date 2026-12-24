import sqlite3,sys,struct
db=sys.argv[1]
c=sqlite3.connect('file:'+db.replace(' ','%20')+'?mode=ro',uri=True)
PS=c.execute('pragma page_size').fetchone()[0]; PC=c.execute('pragma page_count').fetchone()[0]
objs=c.execute("select name,type,tbl_name,rootpage from sqlite_master where rootpage>0").fetchall()
f=open(db,'rb',buffering=0)
def pg(n):
    f.seek((n-1)*PS); return f.read(PS)
def kids(b,h=0):
    n=struct.unpack_from('>H',b,h+3)[0]
    r=[struct.unpack_from('>I',b,struct.unpack_from('>H',b,h+12+2*i)[0])[0] for i in range(n)]
    r.append(struct.unpack_from('>I',b,h+8)[0]); return r
out={}; free={}
import random
random.seed(1)
def leaffree(n):
    b=pg(n); h=100 if n==1 else 0
    nc=struct.unpack_from('>H',b,h+3)[0]; cs=struct.unpack_from('>H',b,h+5)[0] or 65536
    fr=cs-(h+8+2*nc)+b[h+7]; p=struct.unpack_from('>H',b,h+1)[0]
    while p:
        nx,sz=struct.unpack_from('>HH',b,p); fr+=sz; p=nx
    return fr
for name,typ,tbl,root in objs:
    level=[root]; tot=0
    while True:
        tot+=len(level)
        b=pg(level[0]); t=b[100 if level[0]==1 else 0]
        if t in (10,13): break
        nxt=[]
        for n in level: nxt+=kids(pg(n),100 if n==1 else 0)
        level=nxt
    s=random.sample(level,min(300,len(level)))
    out[name]=(typ,tbl,tot,sum(map(leaffree,s))/len(s)/PS)
c.close()
v={}
for l in open('v44.txt',encoding='utf-8'):
    a=l.strip().split('|')
    if len(a)>=3: v[a[0]]=(int(a[1]),float(a[2]),float(a[-1]))
print('pages',PC,'walked',sum(x[2] for x in out.values()),'fresh total',sum(x[0] for x in v.values()))
rows=[(out.get(k,(0,0,0,0))[2]-v.get(k,(0,0,0))[0],k) for k in set(out)|set(v)]
rows.sort(reverse=True)
mb=PS/1e6
for d,k in rows[:28]+rows[-6:]:
    o=out.get(k); w=v.get(k)
    print(f"{k:40s} installed {o[2]*mb if o else 0:8.1f} MB  fresh {w[0]*mb if w else 0:8.1f} MB  diff {d*mb:+7.1f}  empty-in-leaves {100*o[3] if o else 0:4.1f}% {'ONLY-INSTALLED' if not w else ''}{'ONLY-FRESH' if not o else ''}")
