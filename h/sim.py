# Independent QA harness for lib8166: simulate the blank-row Tanakh verse gate on the Sefaria export.
import csv, json, os, re, sys, glob, pickle, collections
csv.field_size_limit(10**9)
D='/tmp/w/data/sef'
meta={}
for f in glob.glob(D+'/schemas/*.json'):
    try: j=json.load(open(f))
    except Exception: continue
    t=j.get('title');
    if not t: continue
    meta[t]=dict(dep=(j.get('dependence') or None), bases=[b['en'] for b in (j.get('base_text_titles') or [])],
                 cat=(j.get('categories') or [''])[0], he=j.get('heTitle'))
def bases_of(t):
    m=meta.get(t)
    if not m: return []
    b=list(m['bases'])
    if not b and ' on ' in t: b=[t.split(' on ',1)[1]]   # INFERRED_TITLE fallback
    return b
def is_tanakh_base(t):
    m=meta.get(t); return bool(m) and m['dep'] is None and m['cat']=='Tanakh'
def title_addr(ref):
    i=ref.rstrip().rfind(' ');  return ref[:i], ref[i+1:]
ADDR=re.compile(r'^(\d+):(\d+)(?:-(\d+))?$')
def chrange(ref):
    t,a=title_addr(ref); m=ADDR.match(a)
    if not m: return None
    ch,f=int(m[1]),int(m[2]); l=int(m[3]) if m[3] else f
    return None if l<f else (ch,f,l)
def top(ref):
    t,a=title_addr(ref); return a.split(':')[0].split('-')[0]
homes=collections.defaultdict(set); blanks=[]; typed_ct=0
files=[f for f in glob.glob(D+'/links/links*.csv') if 'by_book' not in f]
for f in files:
    with open(f,newline='') as fh:
        r=csv.reader(fh); h=next(r); i1,i2,ic,it1,it2=h.index('Citation 1'),h.index('Citation 2'),h.index('Conection Type'),h.index('Text 1'),h.index('Text 2')
        for row in r:
            if len(row)<=it2: continue
            c1,c2,conn,t1,t2=row[i1].strip(),row[i2].strip(),row[ic].strip().lower(),row[it1].strip(),row[it2].strip()
            if conn not in ('commentary',''): continue
            a,b=is_tanakh_base(t1),is_tanakh_base(t2)
            if a==b: continue
            dep,base,dt,bt=(c2,c1,t2,t1) if a else (c1,c2,t1,t2)
            if bt not in bases_of(dt): continue
            if conn=='commentary':
                homes[dep].add(base); typed_ct+=1
            else:
                blanks.append((dep,base,dt,bt))
pickle.dump((dict(homes),blanks),open('/tmp/w/h/rows.pkl','wb'))
print('typed homes rows',typed_ct,'deps with homes',len(homes),'blank rows',len(blanks))
