import re,sqlite3,time,sys,os
db=sys.argv[1]
fd=os.open(db,os.O_RDONLY); os.posix_fadvise(fd,0,0,os.POSIX_FADV_DONTNEED); os.close(fd)
c=sqlite3.connect(f'file:{db}?mode=ro',uri=True)
txt=open('/home/user/otzaria/lib/migration/database/sql/LinkQueries.sq').read()
Q={m.group(1):re.sub(r'/\*.*?\*/','',re.sub(r'--[^\n]*','',m.group(2))) for m in re.finditer(r'^(\w+):\s*\n(.*?);',txt,re.S|re.M)}
q=Q['selectCommentatorsByBook']
out=[]
for b in (1,103,104,382,28):
    s=time.perf_counter(); r=c.execute(q,(b,)).fetchall(); out.append(round((time.perf_counter()-s)*1000))
print(db.split('/')[-1],'cold ms',out,'sum',sum(out))
