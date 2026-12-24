import csv,sys,statistics as st
cols=['ui_cpu_ms','max_build_ms','ui_block_ms','cpu_ms','frames_over50','max_raster_ms','lag_run_ms']
for f in sys.argv[1:]:
    rows=[r for r in csv.DictReader(open(f),delimiter='\t') if r['phase'] in('cold',) and not r['error']]
    acts=sorted(set(r['action'] for r in rows))
    for a in acts:
        rs=[r for r in rows if r['action']==a]
        out=[]
        for c in cols:
            v=[float(r[c]) for r in rs if r[c] not in('',None)]
            out.append(f"{c}={st.median(v):.0f}[{min(v):.0f}..{max(v):.0f}]" if v else f"{c}=-")
        print(f.split('/')[-1],a,f"n={len(rs)}",' '.join(out))
