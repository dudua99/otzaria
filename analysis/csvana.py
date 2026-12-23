import csv,glob,collections,re,json
SA={"Shulchan Arukh, Orach Chayim","Shulchan Arukh, Yoreh De'ah","Shulchan Arukh, Even HaEzer","Shulchan Arukh, Choshen Mishpat"}
typed=collections.defaultdict(set); blank=collections.defaultdict(set); other=collections.Counter()
book_of={}
for f in sorted(glob.glob('/tmp/l42/sx/links/links*.csv')):
    for r in csv.DictReader(open(f,encoding='utf-8')):
        t1,t2=r['Text 1'],r['Text 2']
        if t1 in SA and t2 not in SA: base,dep,dt=r['Citation 1'],r['Citation 2'],t2
        elif t2 in SA and t1 not in SA: base,dep,dt=r['Citation 2'],r['Citation 1'],t1
        else: continue
        ct=(r['Conection Type'] or '').strip().lower()
        book_of[dep]=dt
        if ct=='commentary': typed[dep].add(base)
        elif ct in('','none'): blank[dep].add(base)
        else: other[ct]+=1
def siman(ref):
    m=re.search(r' (\d+)(?::(\d+))?(?:-(\d+))?$',ref)
    return (int(m.group(1)), m.group(2)) if m else (None,None)
def depsiman(ref):
    m=re.search(r' (\d+):',ref); return int(m.group(1)) if m else None
st=collections.Counter(); per=collections.Counter(); ex=[]
for dep,bs in blank.items():
    ds=depsiman(dep)
    same=[b for b in bs if siman(b)[0]==ds and siman(b)[0] is not None]
    if not same: continue
    t=typed.get(dep,set())
    for b in same:
        if b in t: st['blank_dup_of_typed']+=1; continue
        if t: st['blank_same_siman_with_typed_home']+=1; per[book_of[dep]]+=1; ex.append((dep,b,sorted(t)))
        else: st['blank_same_siman_no_typed']+=1
print(dict(st)); print(other.most_common(5))
for k,v in per.most_common(70): print(v,k)
json.dump(ex,open('/tmp/l42/w/csv_ex.json','w'))
