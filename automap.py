import sqlite3,re,json,collections,sys
def norm(t): return re.sub(r'[֑-ׇ"\'״׳\s,.\-–;:()\[\]]','',t or '')
def body(h):
    h=re.sub(r'<h1>.*?</h1>','',h,count=1); h=re.sub(r'<[^>]+>','',h); return norm(h)
def L(p): return {r[0]:dict(title=r[1],path=r[2],lines=r[3],authors=json.loads(r[4] or '[]'),head=r[5]) for r in sqlite3.connect(p).execute('select id,title,path,totalLines,authors,head from b')}
Z,O=L(sys.argv[1]),L(sys.argv[2])
def index(D,key):
    m=collections.defaultdict(list)
    for i,d in D.items():
        k=key(d)
        if k: m[k].append(i)
    return m
keys={
 'title':lambda d:norm(d['title']),
 'title+lines':lambda d:(norm(d['title']),d['lines']),
 'text5':lambda d:body(d['head'])[:400] if len(body(d['head']))>=40 else None,
 'text5+lines':lambda d:(body(d['head'])[:400],d['lines']) if len(body(d['head']))>=40 else None,
 'title+text5':lambda d:(norm(d['title']),body(d['head'])[:400]),
 'title+text5+lines':lambda d:(norm(d['title']),body(d['head'])[:400],d['lines']),
}
res={}
for name,k in keys.items():
    iz,io=index(Z,k),index(O,k)
    uniq={iz[x][0]:io[x][0] for x in iz if x in io and len(iz[x])==1 and len(io[x])==1}
    amb=sum(1 for x in iz if x in io and (len(iz[x])>1 or len(io[x])>1))
    res[name]=uniq
    print('%-18s unique-both matches: %5d  (same id: %4d)  ambiguous keys: %d'%(name,len(uniq),sum(a==b for a,b in uniq.items()),amb))
# certain = title+text5+lines unique; check agreement with title-only map
cert=res['title+text5+lines']
t=res['title']
conf=sum(1 for a,b in t.items() if a in cert and cert[a]!=b)
print('Zayit books',len(Z),'Otzaria books',len(O))
print('certain (title+text5+lines):',len(cert),'= %.1f%% of Zayit books'%(100*len(cert)/len(Z)))
only_title=[a for a in t if a not in cert]
print('title-unique but not certain:',len(only_title))
# reasons
r=collections.Counter()
for a in only_title:
    b=t[a]; z,o=Z[a],O[b]
    r[('lines '+('=' if z['lines']==o['lines'] else '≠'))+(' text '+('=' if body(z['head'])[:400]==body(o['head'])[:400] else '≠'))]+=1
print(r.most_common())
json.dump({str(a):b for a,b in cert.items()},open('certain_map.json','w'))
json.dump({str(a):b for a,b in t.items()},open('title_map.json','w'))
