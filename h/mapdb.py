import pickle,sqlite3,json,glob,re,collections
homes,blanks=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
demoted=pickle.load(open('/tmp/w/h/demoted.pkl','rb'))
he={}
for f in glob.glob('/tmp/w/data/sef/schemas/*.json'):
    try: j=json.load(open(f)); he[j['title']]=j.get('heTitle')
    except Exception: pass
c=sqlite3.connect('/tmp/w/data/v44.db')
books={t:i for i,t in c.execute('select id,title from book')}
def heb(n):
    out=''; 
    for v,s in [(400,'ת'),(300,'ש'),(200,'ר'),(100,'ק')]:
        while n>=v: out+=s; n-=v
    if n==15: return out+'טו'
    if n==16: return out+'טז'
    for v,s in [(90,'צ'),(80,'פ'),(70,'ע'),(60,'ס'),(50,'נ'),(40,'מ'),(30,'ל'),(20,'כ'),(10,'י')]:
        if n>=v: out+=s; n-=v; break
    if n: out+=' אבגדהוזחט'[n]
    return out
linecache={}
def lines_of(bid):
    if bid not in linecache:
        linecache[bid]={re.sub(r'\s+',' ',r):i for i,r in c.execute('select id,heRef from line where bookId=? and heRef is not null',(bid,))}
    return linecache[bid]
def ta(ref):
    i=ref.rstrip().rfind(' '); return ref[:i], ref[i+1:]
def lid(title,nums):
    h=he.get(title); bid=books.get(h)
    if bid is None: return None,None
    L=lines_of(bid)
    key=h+', '+', '.join(heb(n) for n in nums)
    return bid,L.get(key)
miss=collections.Counter(); found=[]; nolink=0
for dep,base,dt,bt in demoted:
    dn=[int(x) for x in ta(dep)[1].split(':')]
    m=re.match(r'(\d+):(\d+)(?:-(\d+))?$',ta(base)[1]); ch,f=int(m[1]),int(m[2]); l=int(m[3] or f)
    dbid,dl=lid(dt,dn)
    if dl is None: miss['dep:'+dt]+=1; continue
    bbid,_=lid(bt,[ch,f])
    if bbid is None: miss['base:'+bt]+=1; continue
    tl=[lid(bt,[ch,v])[1] for v in range(f,l+1)]; tl=[x for x in tl if x]
    q=f"select id,connectionTypeId,sourceLineId,targetLineId from link where ((sourceLineId=? and targetLineId in ({','.join('?'*len(tl))})) or (targetLineId=? and sourceLineId in ({','.join('?'*len(tl))})))"
    rs=c.execute(q,[dl,*tl,dl,*tl]).fetchall() if tl else []
    com=[r for r in rs if r[1]==1]
    if not com: nolink+=1
    found.append((dep,base,dt,bt,dl,[r[0] for r in com],[r[1] for r in rs]))
print('mapped',len(found),'dep/base not in DB',sum(miss.values()),'rows with no COMMENTARY link in v44',nolink)
print(miss.most_common(20))
links={l for x in found for l in x[5]}; deplines={x[4] for x in found if x[5]}
print('v44 COMMENTARY links demoted',len(links),'comment lines',len(deplines),'books',len({x[2] for x in found if x[5]}))
pickle.dump(found,open('/tmp/w/h/found.pkl','wb'))
# lines left with no COMMENTARY to the base book
left=0; ex=[]
for dl in deplines:
    rs=c.execute('select id from link where connectionTypeId=1 and (sourceLineId=? or targetLineId=?)',(dl,dl)).fetchall()
    if not {r[0] for r in rs}-links: left+=1; ex.append(dl)
print('comment lines left without any COMMENTARY link:',left, ex[:10])
