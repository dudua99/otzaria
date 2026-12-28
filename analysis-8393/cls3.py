import csv,glob,json,re,collections,random,html
files={}
for f in glob.glob('/tmp/sx/json/**/merged.json',recursive=True):
    files[f.split('/')[-2]]=f
cache={}
def text(book):
    if book not in cache: cache[book]=json.load(open(files[book]))['text'] if book in files else None
    return cache[book]
def daf_idx(a):
    m=re.match(r'(\d+)([ab])$',a); return (int(m.group(1))-1)*2+(m.group(2)=='b')
def segpath(ref,book):
    addr=ref[len(book):].strip()
    if '-' in addr: addr=addr.split('-')[0]
    parts=addr.split(':')
    return daf_idx(parts[0]),[int(p)-1 for p in parts[1:]]
def maha_ctx(ref,book):
    d,ps=segpath(ref,book); t=text(book)
    try: segs=t[d]
    except Exception: return None,None,None
    lab=None; dh=None
    for dd in range(d-1,-1,-1):
        for x in reversed(t[dd] or []):
            l=label(x)
            if not l.startswith('OTHER'): lab=l; break
        if lab: break
    for i in range(0,ps[0]+1 if ps else 1):
        if i>=len(segs): return None,None,None
        s=strip(segs[i]).strip()
        l=label(segs[i])
        if not l.startswith('OTHER'): lab=l
        m=re.search(r'ד"ה\s+(.+?)(?:\s+כו\'|\s+וכו\'|\s+עכ"ל|\.|:|$)',s)
        if m and not s.startswith('בא"ד'): dh=m.group(1)
        if i==ps[0]: return lab,dh,s
    return None,None,None
def seg(ref,book):
    addr=ref[len(book):].strip()
    parts=addr.split(':')
    if '-' in addr: parts=addr.split('-')[0].split(':')
    t=text(book)
    try:
        x=t[daf_idx(parts[0])]
        for p in parts[1:]: x=x[int(p)-1]
        while isinstance(x,list): x=x[0] if x else ''
        return x
    except Exception: return None
def strip(s): return re.sub(r'<[^>]+>','',html.unescape(s or ''))
def label(m):
    s=strip(m).strip()
    for k,pat in [('TOS',r"^(תוס'|תוספות|בתוס')"),('RASHI',r'^(בפרש"י|פרש"י|ברש"י|רש"י|בפירש"י|פירש"י)'),('GEM',r"^(גמ'|גמרא|בגמ'|מתני'|במתני'|משנה)")]:
        if re.match(pat,s): return k
    return 'OTHER:'+s[:12]
def norm(s): return re.sub(r'[^\u05d0-\u05ea ]','',strip(s)).split()
def dh_match(m,t):
    # maharsha: 'תוס' בד"ה XXX כו'' ; tosafot DH = first bold
    ms=strip(m); mm=re.search(r'ד"ה\s+(.+?)(?:\s+כו\'|\s+וכו\'|\.|$)',ms)
    tb=re.match(r'\s*<b>(.*?)</b>',t or '')
    if not mm or not tb: return None
    a=norm(mm.group(1))[:2]; b=norm(tb.group(1))
    return bool(a) and all(w in b[:6] for w in a)
NINE={'Bava Batra','Bava Kamma','Berakhot','Gittin','Makkot','Ketubot','Pesachim','Kiddushin','Shevuot'}
stat=collections.Counter(); rows=[]
for f in glob.glob('links/links[0-9]*.csv'):
    for r in csv.reader(open(f)):
        if len(r)<5: continue
        a,b=r[3],r[4]; c1,c2=r[0],r[1]
        if a.startswith('Tosafot on ') and b.startswith('Chidushei Halachot on '): a,b,c1,c2=b,a,c2,c1
        if not (a.startswith('Chidushei Halachot on ') and b.startswith('Tosafot on ')): continue
        tr=a[len('Chidushei Halachot on '):]
        if b!='Tosafot on '+tr: continue
        ms=seg(c1,a); ts=seg(c2,b)
        if ms is None: stat['nomah']+=1; continue
        lab,dh,_=maha_ctx(c1,a); lab=lab or 'NONE'; lab2=lab
        tdh=strip(ts or '').split(' - ')[0] if ts else ''
        dm=None
        if lab=='TOS' and dh:
            f=lambda w: w.replace('ו','').replace('י','')
            x=[f(w) for w in norm(dh)[:2]]; y=[f(w) for w in norm(tdh)[:8]]
            dm=bool(x) and all(any(v.startswith(w) or w.startswith(v) for v in y) for w in x)
        same_daf=c1[len(a):].strip().split(':')[0]==c2[len(b):].strip().split(':')[0]
        grp='nine' if tr in NINE else 'nineteen'
        stat[(grp,r[2] or 'blank',lab2,dm,same_daf)]+=1
        rows.append((grp,r[2] or "blank",lab,dm,same_daf,c1,c2,strip(ms)[:160],strip(ts)[:100],dh))
for k,v in sorted(stat.items(),key=lambda x:str(x[0])): print(k,v)
json.dump(rows,open('/tmp/sx/rows.json','w'),ensure_ascii=False)

def fz(w): return w.replace('ו','').replace('י','').replace('א','')
def quote_ok(c1,a,c2,b):
    ms=strip(seg(c1,a) or ''); ts=strip(seg(c2,b) or '')
    m=re.search(r'(?:ד"ה|בא"ד)\s+(.*?)(?:כו\'|וכו\'|עכ"ל|$)',ms)
    if not m: return None
    q=[fz(w) for w in norm(m.group(1)) if len(w)>1][:6]
    if len(q)<2: return None
    tw=set(fz(w) for w in norm(ts))
    hit=sum(1 for w in q if w in tw)
    return hit/len(q)
import random
random.seed(8393)
xs=[r for r in rows if r[0]=='nineteen' and (r[1]=='commentary' or (r[1]=='blank' and r[4]))]
samp=random.sample(xs,40)
out=[]
for i,x in enumerate(samp):
    a=x[5].rsplit(' ',1)[0]; b=x[6].rsplit(' ',1)[0]
    out.append((i+1,x[1],x[5],x[6],quote_ok(x[5],a,x[6],b)))
for o in out: print(o)
# global
import collections
agg=collections.Counter()
for x in rows:
    a=x[5].rsplit(' ',1)[0]; b=x[6].rsplit(' ',1)[0]
    q=quote_ok(x[5],a,x[6],b)
    k='na' if q is None else ('ok' if q>=0.5 else 'bad')
    agg[(x[0],x[1],x[4],k)]+=1
for k,v in sorted(agg.items()): print(k,v)
