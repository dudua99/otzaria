import pickle,collections
meta,tot,typ,blank=pickle.load(open('/tmp/sx/pairs.pkl','rb'))
def lc(a,b): return tot.get(tuple(sorted((a,b))),0)
def ty(a,b): return typ.get(tuple(sorted((a,b))),0)
b2d=collections.defaultdict(set)
for t,m in meta.items():
    if m['dep']:
        for b in m['base']: b2d[b].add(t)
rows=[]
for d,m in meta.items():
    if not m['dep'] or not m['base']: continue
    for p in m['base']:
        ndp=lc(d,p)
        for s in b2d[p]:
            if s==d or s in m['base']: continue
            if d in meta[s]['base']: continue
            nds=lc(d,s)
            if nds<50: continue
            if lc(s,p)<=ndp: continue
            rows.append((d,s,p,nds,ndp,nds/ndp if ndp else 99,ty(d,s)))
import sys
for r in sorted(rows,key=lambda r:(meta[r[0]]['coll'] or '',r[0])):
    d,s,p,nds,ndp,ratio,t=r
    print(f"{d[:45]:45} -> {s[:35]:35} DS {nds:5} DP {ndp:5} r {ratio:.2f} typedDS {t:5} share {t/nds:.2f} {'CHAIN' if ratio>=0.8 else ''} | {meta[d]['cats'][2] if meta[d]['cats'] and len(meta[d]['cats'])>2 else ''} / {meta[s]['cats'][2] if meta[s]['cats'] and len(meta[s]['cats'])>2 else ''}")
