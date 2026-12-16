import sqlite3,re,sys
def norm(t): return re.sub(r'[֑-ׇ"\'״׳\s,.\-–]','',t or '')
def body(h): 
    h=re.sub(r'<h1>.*?</h1>','',h,count=1); h=re.sub(r'<[^>]+>','',h); return norm(h)[:200]
def L(p): return {r[0]:r[1:] for r in sqlite3.connect(p).execute('select id,title,path,totalLines,head from b')}
A,B=L(sys.argv[1]),L(sys.argv[2])
diff=[i for i in set(A)&set(B) if norm(A[i][0])!=norm(B[i][0])]
reused=[i for i in diff if body(A[i][3])[:60]!=body(B[i][3])[:60] and A[i][2]!=B[i][2]]
print('ids with changed title',len(diff),'| of them different text AND line count (likely different book)',len(reused))
for i in sorted(reused)[:int(sys.argv[3]) if len(sys.argv)>3 else 10]: print(' ',i,A[i][0],'|',B[i][0])
