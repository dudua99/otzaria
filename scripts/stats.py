# per b-tree: total pages (walk), leaf pages, avg free bytes fraction in leaves (sampled 400 leaves), read-only
import sqlite3,sys,struct,random
db=sys.argv[1]
c=sqlite3.connect('file:'+db+'?mode=ro',uri=True)
PS=c.execute('pragma page_size').fetchone()[0]; PC=c.execute('pragma page_count').fetchone()[0]; FL=c.execute('pragma freelist_count').fetchone()[0]
objs=c.execute("select name,type,tbl_name,rootpage from sqlite_master where rootpage>0").fetchall()
f=open(db,'rb',buffering=0)
def pg(n): f.seek((n-1)*PS); return f.read(PS)
def kids(b,h):
    n=struct.unpack_from('>H',b,h+3)[0]
    r=[struct.unpack_from('>I',b,struct.unpack_from('>H',b,h+12+2*i)[0])[0] for i in range(n)]
    r.append(struct.unpack_from('>I',b,h+8)[0]); return r
def leaffree(n):
    b=pg(n); h=100 if n==1 else 0
    nc=struct.unpack_from('>H',b,h+3)[0]; cs=struct.unpack_from('>H',b,h+5)[0] or 65536
    fr=cs-(h+8+2*nc)+b[h+7]; p=struct.unpack_from('>H',b,h+1)[0]
    while p:
        nx,sz=struct.unpack_from('>HH',b,p); fr+=sz; p=nx
    return fr
random.seed(1)
print(f"#pages\t{PC}\tfreelist\t{FL}\tpagesize\t{PS}")
for name,typ,tbl,root in objs:
    level=[root]; tot=0
    while True:
        tot+=len(level)
        b=pg(level[0]); h=100 if level[0]==1 else 0; t=b[h]
        if t in (10,13): break
        nxt=[]
        for n in level: nxt+=kids(pg(n),100 if n==1 else 0)
        level=nxt
    s=random.sample(level,min(400,len(level)))
    print(f"{name}\t{typ}\t{tot}\t{len(level)}\t{sum(map(leaffree,s))/len(s)/PS:.4f}")
