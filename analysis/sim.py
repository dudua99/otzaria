import json,collections,re,random
rows=json.load(open('/home/user/data/tanakh_rows.json'))
rows=[r for r in rows if r[3].endswith(r[4])]
def addr(ref): return ref.rsplit(' ',1)[-1]
PT=re.compile(r'^(\d+):(\d+)(?:-(\d+))?$')
def rng(ref):
    m=PT.match(addr(ref))
    if not m: return None
    a=int(m.group(2)); b=int(m.group(3) or a)
    return int(m.group(1)),a,b
homes=collections.defaultdict(set)
for ct,dep,base,dt,bt in rows:
    if ct=='commentary': homes[dep].add(base)
st=collections.Counter(); cand=[]
for ct,dep,base,dt,bt in rows:
    if ct!='': continue
    st['blank']+=1
    dtok=addr(dep).split(':')[0]; btok=addr(base).split(':')[0]
    if not (dtok.isdigit() and btok.isdigit()): st['nonnum']+=1; continue
    if dtok!=btok: st['crosschapter(already REF)']+=1; continue
    st['samechapter']+=1
    h=[x for x in homes.get(dep,()) if x.rsplit(' ',1)[0]==base.rsplit(' ',1)[0]]
    if not h: st['no_home(kept)']+=1; continue
    b=rng(base)
    if b is None: st['base_unparsed(kept)']+=1; continue
    hr=[rng(x) for x in h]
    if any(x is None for x in hr): st['home_unparsed(kept)']+=1; continue
    ch,a1,a2=b
    if any(hc==ch and not (a2<h1 or a1>h2) for hc,h1,h2 in hr): st['overlaps_home(kept)']+=1; continue
    if any(hc!=ch for hc,_,_ in hr): st['home_other_chapter']+=1
    st['DEMOTE']+=1; cand.append((dep,base,sorted(h),dt))
print(dict(st))
bybook=collections.Counter(c[3] for c in cand)
print(len(bybook)); print(bybook.most_common(60))
json.dump(cand,open('/home/user/data/cand.json','w'))
