import sqlite3,json,sys,re
def norm(t): return re.sub(r'[֑-ׇ"\'״׳\s,.\-–]','',t or '')
def load(p):
    if p.endswith('.json'):
        return {d['id']:(d['title'],d['path'],d.get('totalLines',0)) for d in json.load(open(p))}
    c=sqlite3.connect(p); return {r[0]:(r[1],r[2],r[3]) for r in c.execute('select id,title,path,totalLines from b')}
A,B=load(sys.argv[1]),load(sys.argv[2])
common=set(A)&set(B)
same=[i for i in common if A[i][0]==B[i][0]]
samen=[i for i in common if norm(A[i][0])==norm(B[i][0])]
samel=[i for i in samen if A[i][2]==B[i][2]]
print('A books',len(A),'maxid',max(A),'| B books',len(B),'maxid',max(B))
print('ids in both',len(common),'same exact title',len(same),'same normalized title',len(samen),'and same totalLines',len(samel))
# title-based matching
def idx(D):
    m={}
    for i,(t,p,l) in D.items(): m.setdefault(norm(t),[]).append(i)
    return m
ia,ib=idx(A),idx(B)
uniq=[(ia[k][0],ib[k][0]) for k in ia if k in ib and len(ia[k])==1 and len(ib[k])==1]
print('titles unique in both',len(uniq),'of which same id',sum(a==b for a,b in uniq))
# id ranges where match
if len(sys.argv)>3:
    bad=sorted(i for i in common if norm(A[i][0])!=norm(B[i][0]))
    print('first mismatching ids',bad[:15])
    for i in bad[:8]: print(' ',i,A[i][0],'|',B[i][0])
