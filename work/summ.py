import csv, sys, statistics as st, collections
def load(p):
    d=collections.defaultdict(lambda: collections.defaultdict(list))
    for r in csv.DictReader(open(p), delimiter='\t'):
        if r.get('error'): continue
        key=(r['action'], 'cold' if r['phase']=='cold' else 'warm')
        for m in ['rebuilds','ui_block_ms','ui_cpu_ms','max_build_ms','lag_run_ms','cpu_ms','rss_mb','reaction_ms']:
            v=r.get(m,'')
            if v not in ('',None): d[key][m].append(float(v))
    return d
a=load(sys.argv[1]); b=load(sys.argv[2])
ms=['rebuilds','ui_block_ms','ui_cpu_ms','max_build_ms','lag_run_ms','cpu_ms','rss_mb','reaction_ms']
print('| action | phase | n before/after | '+' | '.join(ms)+' |')
print('|'+'---|'*(3+len(ms)))
for k in sorted(set(a)|set(b)):
    cells=[]
    for m in ms:
        x=a[k].get(m,[]); y=b[k].get(m,[])
        if not x or not y: cells.append('-'); continue
        mx, my = st.median(x), st.median(y)
        pct = (my-mx)/mx*100 if mx else 0
        cells.append(f'{mx:,.0f} → {my:,.0f} ({pct:+.0f}%)')
    n=f"{len(a[k].get('ui_block_ms',[]))}/{len(b[k].get('ui_block_ms',[]))}"
    print(f'| {k[0]} | {k[1]} | {n} | '+' | '.join(cells)+' |')
