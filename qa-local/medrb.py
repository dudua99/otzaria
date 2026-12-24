import csv,sys,statistics as st
mets=['content_ms','quiet_ms','cpu_ms','frames','ui_cpu_ms','max_build_ms','lag_run_ms','ui_block_ms','rss_mb']
def rows(p): return [r for r in csv.DictReader(open(p),delimiter='\t') if r['phase']=='cold']
d,b=rows(sys.argv[1]),rows(sys.argv[2])
acts=[]
for r in d:
    if r['action'] not in acts: acts.append(r['action'])
for a in acts:
    for m in mets:
        def v(R):
            o=[]
            for r in R:
                if r['action']==a and r.get(m) not in (None,'','null'):
                    try:o.append(float(r[m]))
                    except:pass
            return o
        x,y=v(d),v(b)
        if not x or not y: continue
        mx,my=st.median(x),st.median(y)
        print(f"{a}\t{m}\tdev {mx:.0f} [{min(x):.0f}..{max(x):.0f}] n={len(x)}\tbr {my:.0f} [{min(y):.0f}..{max(y):.0f}] n={len(y)}\t{(my-mx)/mx*100 if mx else 0:+.0f}%")
