import csv,sys,statistics as st,collections
# per-launch median of warm rows for each metric; then median and range across launches
def load(p):
    rows=list(csv.DictReader(open(p),delimiter='\t'))
    by=collections.defaultdict(lambda: collections.defaultdict(lambda: collections.defaultdict(list)))
    for r in rows:
        if r.get('error'): continue
        if r['phase']=='cold': continue
        for m in ['ui_block_ms','reaction_ms','ui_cpu_ms','cpu_ms','rebuilds','max_build_ms']:
            if r.get(m): by[r['action']][(r['run'],r.get('calibration_ms'))][m].append(float(r[m]))
    return by
a=load(sys.argv[1]); b=load(sys.argv[2])
for act in sorted(a):
    print(f'## {act} (warm, per launch median; launches base/branch {len(a[act])}/{len(b[act])})')
    for m in ['ui_block_ms','reaction_ms','ui_cpu_ms','cpu_ms','rebuilds','max_build_ms']:
        xa=[st.median(v[m]) for v in a[act].values() if v[m]]; xb=[st.median(v[m]) for v in b[act].values() if v[m]]
        if not xa or not xb: continue
        f=lambda xs: f"med {st.median(xs):,.0f} [{min(xs):,.0f}..{max(xs):,.0f}]"
        print(f'- {m}: dev {f(xa)} | branch {f(xb)} | {(st.median(xb)-st.median(xa))/st.median(xa)*100:+.0f}%  dev launches: {", ".join(f"{x:.0f}" for x in xa)}; branch: {", ".join(f"{x:.0f}" for x in xb)}')
