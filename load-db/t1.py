import re,sqlite3,time
c=sqlite3.connect('file:/root/db/seforim.db?mode=ro',uri=True)
txt=open('/home/user/otzaria/lib/migration/database/sql/LinkQueries.sq').read()
Q={m.group(1):re.sub(r'/\*.*?\*/','',re.sub(r'--[^\n]*','',m.group(2))) for m in re.finditer(r'^(\w+):\s*\n(.*?);',txt,re.S|re.M)}
def t(name,args,n=3):
    sql=Q[name]; ts=[]
    for i in range(n):
        s=time.perf_counter(); r=c.execute(sql,args).fetchall(); ts.append((time.perf_counter()-s)*1000)
    print(f'{name}{args}: rows={len(r)} first={ts[0]:.1f}ms warm={min(ts):.1f}ms')
for b in (1,103,382,3860,28):
    t('selectCommentatorsByBook',(b,))
for b,(a,z) in ((1,(0,60)),(103,(0,60)),(382,(0,60))):
    t('selectCommentatorsByLineRange',(b,a,z))
print(Q['selectCommentatorsByLineRange'])
print('---plan')
for r in c.execute('EXPLAIN QUERY PLAN '+Q['selectCommentatorsByLineRange'],(1,0,60)): print(r[3])
alt=Q['selectCommentatorsByLineRange'].replace('FROM link l\n','FROM line sl\nJOIN link l ON l.sourceLineId = sl.id\n').replace('JOIN line sl ON l.sourceLineId = sl.id\n','').replace('WHERE l.sourceBookId = ?','WHERE sl.bookId = ? AND l.sourceBookId = sl.bookId')
print(alt)
for r in c.execute('EXPLAIN QUERY PLAN '+alt,(1,0,60)): print(r[3])
for b in (1,103,382):
    ts=[]
    for i in range(3):
        s=time.perf_counter(); r1=c.execute(alt,(b,0,60)).fetchall(); ts.append((time.perf_counter()-s)*1000)
    r0=c.execute(Q['selectCommentatorsByLineRange'],(b,0,60)).fetchall()
    print(b,'alt warm',round(min(ts),1),'same' if r0==r1 else 'DIFF', len(r0),len(r1))
