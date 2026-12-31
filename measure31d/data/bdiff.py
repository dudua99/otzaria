import sys,re,glob,os,collections
# bdiff.py devwork fixwork : per action, widget types whose build count differs (sum over runs / runs)
def load(work):
    out=collections.defaultdict(lambda: collections.Counter()); n=collections.Counter()
    for log in sorted(glob.glob(os.path.join(work,'run-*/app.log'))):
        for line in open(log,errors='replace'):
            m=re.search(r'\] \S+ (.+?): built (\d+): (.*)$',line)
            if not m: continue
            a=m.group(1); n[a]+=1
            for part in re.findall(r'(\S.*?)=(\d+)(?:, |$)',m.group(3)):
                out[a][part[0].strip()]+=int(part[1])
    return out,n
d,dn=load(sys.argv[1]); f,fn=load(sys.argv[2])
for a in d:
    keys=set(d[a])|set(f[a])
    diffs=[(k,d[a][k]/max(dn[a],1),f[a][k]/max(fn[a],1)) for k in keys]
    diffs=[x for x in diffs if abs(x[1]-x[2])>=1]
    diffs.sort(key=lambda x: -abs(x[1]-x[2]))
    print(f"== {a}: dev {sum(d[a].values())/max(dn[a],1):.0f} fix {sum(f[a].values())/max(fn[a],1):.0f}")
    for k,x,y in diffs[:12]: print(f"   {k}: {x:.1f} -> {y:.1f}")
