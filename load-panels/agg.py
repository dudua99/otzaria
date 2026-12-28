import sys, re, collections
# usage: agg.py log [segment-filter-substring] [topN]
path=sys.argv[1]; filt=sys.argv[2] if len(sys.argv)>2 else None; top=int(sys.argv[3]) if len(sys.argv)>3 else 25
seg='LAUNCH'; segs=collections.OrderedDict()
def norm(sql):
    s=re.sub(r"'[^']*'","?",sql); s=re.sub(r"\b\d+\b","N",s); s=re.sub(r"(\?\s*,\s*)+\?","?..",s)
    return s[:150]
for line in open(path,encoding='utf-8',errors='replace'):
    p=line.rstrip('\n').split('\t')
    if len(p)>=3 and p[1]=='MARK':
        k,rest=p[2].split(' ',1)
        seg = ('act ' if k=='ACT' else 'setup ' if k=='SETUP' else 'after ')+rest
        continue
    if len(p)<7: continue
    if not p[3].isdigit(): p=[p[0],p[1]+"|"+p[2]]+p[3:]
    if len(p)<7 or not p[3].isdigit(): continue
    ts,iso,kind,us,rows,sql,st=p[:7]
    d=segs.setdefault(seg,collections.defaultdict(lambda:[0,0,0]))
    frame=st.split(' < ')[0] if st else ''
    frame=re.sub(r'\(package:otzaria/','(',frame)
    callers=' < '.join(re.sub(r' \(package:[^)]*\)','',f) for f in st.split(' < ')[:4])
    key=(iso,norm(sql),callers)
    e=d[key]; e[0]+=1; e[1]+=int(us); e[2]+=max(0,int(rows))
for seg,d in segs.items():
    if filt and filt not in seg: continue
    n=sum(v[0] for v in d.values()); t=sum(v[1] for v in d.values())/1000
    print(f"=== {seg}: {n} stmts, {t:.1f} ms")
    for key,v in sorted(d.items(),key=lambda kv:-kv[1][1])[:top]:
        print(f"  {v[0]:5d}x {v[1]/1000:8.1f}ms rows={v[2]:7d} [{key[0]}] {key[1][:110]} || {key[2][:200]}")
