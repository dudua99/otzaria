import re,sqlite3,time,sys
db=sys.argv[1] if len(sys.argv)>1 else '/root/db/seforim.db'
c=sqlite3.connect(f'file:{db}?mode=ro',uri=True)
txt=open('/home/user/otzaria/lib/migration/database/sql/LinkQueries.sq').read()
Q={m.group(1):re.sub(r'/\*.*?\*/','',re.sub(r'--[^\n]*','',m.group(2))) for m in re.finditer(r'^(\w+):\s*\n(.*?);',txt,re.S|re.M)}
q=Q['selectCommentatorsByBook']
for r in c.execute('EXPLAIN QUERY PLAN '+q,(1,)): print(r[3])
tot=0
for b in (1,103,104,382,28,3860,308):
    ts=[]
    for i in range(5):
        s=time.perf_counter(); r=c.execute(q,(b,)).fetchall(); ts.append((time.perf_counter()-s)*1000)
    ts.sort(); tot+=ts[2]
    print(b,'rows',len(r),'median',round(ts[2],1),'first',round(ts[0],1))
print('sum',round(tot,1))
