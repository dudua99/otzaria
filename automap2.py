import sqlite3,re,json,collections,sys,difflib
def norm(t): return re.sub(r'[֑-ׇ"\'״׳\s,.\-–;:()\[\]]','',t or '')
def letters(h):
    h=re.sub(r'<h1>.*?</h1>','',h,count=1)
    h=re.sub(r'<a [^>]*>.*?</a>',' ',h)   # inline refs differ between generators
    h=re.sub(r'<[^>]+>',' ',h)
    h=re.sub(r'\([א-ת]{1,3}\)',' ',h)      # (א) paragraph markers
    h=re.sub(r'[֑-ׇ]','',h)
    return re.sub(r'[^א-ת]','',h)
def L(p): return {r[0]:dict(title=r[1],lines=r[2],head=r[3]) for r in sqlite3.connect(p).execute('select id,title,totalLines,head from b')}
Z,O=L(sys.argv[1]),L(sys.argv[2])
def sim(a,b):
    a,b=letters(a)[-600:],letters(b)[-600:]   # last part of first 5 lines: skips title/author line differences
    if len(a)<30 or len(b)<30: return None
    return difflib.SequenceMatcher(None,a,b,autojunk=False).ratio()
iz=collections.defaultdict(list); io=collections.defaultdict(list)
for i,d in Z.items(): iz[norm(d['title'])].append(i)
for i,d in O.items(): io[norm(d['title'])].append(i)
cats=collections.Counter(); cert={}; prob={}
for k,zs in iz.items():
    os_=io.get(k,[])
    if not os_: cats['no title match in Otzaria']+=1; continue
    if len(zs)>1 or len(os_)>1: cats['ambiguous title']+=1; continue
    a,b=zs[0],os_[0]; s=sim(Z[a]['head'],O[b]['head']); le=Z[a]['lines']==O[b]['lines']
    if s is None: cats['text too short to verify']+=1; continue
    if s>=0.9 and le: cert[a]=b; cats['CERTAIN: title+lines+text≥0.9']+=1
    elif s>=0.9: prob[a]=b; cats['same text, line count differs']+=1
    elif le: cats['same lines, text differs (<0.9)']+=1
    else: cats['title only (lines and text differ)']+=1
for k,v in sorted(cats.items(),key=lambda x:-x[1]): print('%6d  %s'%(v,k))
print('Zayit books',len(Z),'certain %.1f%%'%(100*len(cert)/len(Z)),'certain+same-text %.1f%%'%(100*(len(cert)+len(prob))/len(Z)))
print('certain with same id:',sum(a==b for a,b in cert.items()))
json.dump({str(a):b for a,b in cert.items()},open('certain_map.json','w')); json.dump({str(a):b for a,b in prob.items()},open('probable_map.json','w'))
