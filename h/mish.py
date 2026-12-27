# Mishnah / SA side effect of the range change: blank rows whose base is a RANGE and the dep has typed homes
import csv,glob,json,re,collections,pickle
csv.field_size_limit(10**9)
meta={}
for f in glob.glob('/tmp/w/data/sef/schemas/*.json'):
    try: j=json.load(open(f)); meta[j['title']]=(j.get('dependence'),(j.get('categories') or [''])[0],[b['en'] for b in j.get('base_text_titles') or []])
    except Exception: pass
SA={"Shulchan Arukh, Orach Chayim","Shulchan Arukh, Yoreh De'ah","Shulchan Arukh, Even HaEzer","Shulchan Arukh, Choshen Mishpat"}
def kind(t):
    m=meta.get(t)
    if not m or m[0]: return None
    if m[1]=='Mishnah': return 'M'
    if t in SA: return 'SA'
    return None
homes=collections.defaultdict(set); bl=[]
for f in glob.glob('/tmp/w/data/sef/links/links[0-9]*.csv'):
    for row in csv.reader(open(f,newline='')):
        if len(row)<5 or row[2] not in ('commentary',''): continue
        k1,k2=kind(row[3]),kind(row[4])
        if bool(k1)==bool(k2): continue
        dep,base,dt,k=(row[1],row[0],row[4],k1) if k1 else (row[0],row[1],row[3],k2)
        m=meta.get(dt); bt=row[3] if k1 else row[4]
        if not m or bt not in (m[2] or ([dt.split(' on ',1)[1]] if ' on ' in dt else [])): continue
        (homes[dep].add(base) if row[2] else bl.append((dep,base,k)))
R=re.compile(r'^(\d+):(\d+)(?:-(\d+))?$')
def cr(r):
    m=R.match(r.rsplit(' ',1)[1]); 
    return (int(m[1]),int(m[2]),int(m[3] or m[2])) if m and int(m[3] or m[2])>=int(m[2]) else None
c=collections.Counter(); ex=[]
for dep,base,k in bl:
    b=cr(base)
    if not b or b[1]==b[2]: continue
    if dep.rsplit(' ',1)[1].split(':')[0]!=str(b[0]): continue
    hs=[h for h in homes.get(dep,()) if h.rsplit(' ',1)[0]==base.rsplit(' ',1)[0]]
    if not hs: continue
    hr=[cr(h) for h in hs]
    if any(x is None for x in hr): continue
    if any(x[0]==b[0] and x[1]<=b[2] and b[1]<=x[2] for x in hr): continue
    c[k]+=1; ex.append((k,dep,base,hs))
print(c); [print(' ',e) for e in ex[:10]]
