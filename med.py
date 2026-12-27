import csv,sys,statistics as st
for f in sys.argv[1:]:
    rows=[r for r in csv.DictReader(open(f),delimiter='\t') if r['cpu']!='cpu']
    for ph in ('cold','warm'):
        rs=[r for r in rows if r['phase']==ph]
        out=[]
        for m in ('ui_block_ms','lag_run_ms','max_build_ms','ui_cpu_ms','content_ms'):
            v=sorted(float(r[m]) for r in rs if r[m])
            out.append(f"{m}={st.median(v):.1f} [{v[0]:.0f}-{v[-1]:.0f}]")
        print(f.split('/')[-1],ph,len(rs),' '.join(out))
