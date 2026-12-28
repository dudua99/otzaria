import pickle,collections
meta,tot,typ,blank=pickle.load(open('/tmp/sx/pairs.pkl','rb'))
def g(c,a,b): return c.get(tuple(sorted((a,b))),0)
work=collections.defaultdict(lambda:[0,0,0,0,0,0])
for d,m in meta.items():
    if not m['dep'] or len(m['base'])!=1: continue
    p=m['base'][0]
    for s,ms in meta.items():
        if s==d or not ms['dep'] or p not in ms['base']: continue
        if g(tot,d,s)==0 or g(tot,s,p)<=g(tot,d,p): continue
        k=(m['coll'],ms['coll'])
        w=work[k]; w[0]+=g(tot,d,s); w[1]+=g(tot,d,p); w[2]+=g(typ,d,s); w[3]+=g(typ,d,p); w[4]+=1
for k,w in sorted(work.items(),key=lambda x:-x[1][2]):
    if w[2]<200: continue
    print(f"{str(k[0])[:28]:28} -> {str(k[1])[:22]:22} vols {w[4]:3} all {w[0]/max(w[1],1):.2f} typed {w[2]/max(w[3],1):.2f} ({w[2]}/{w[3]})")
