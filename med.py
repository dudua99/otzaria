import csv,sys,statistics as st
def load(p):
    rows=list(csv.DictReader(open(p),delimiter='\t'))
    return rows
mets=['ui_cpu_ms','max_build_ms','lag_run_ms','ui_block_ms','frames_over50','content_ms','cpu_ms','max_raster_ms']
d=load(sys.argv[1]); b=load(sys.argv[2])
acts=[]
for r in d:
    if r['action'] not in acts: acts.append(r['action'])
def vals(rows,a,m):
    out=[]
    for r in rows:
        if r['action']==a and r['phase']=='cold' and r.get(m) not in (None,'','null'):
            try: out.append(float(r[m]))
            except: pass
    return out
for a in acts:
    for m in mets:
        x=vals(d,a,m); y=vals(b,a,m)
        if not x or not y: continue
        mx,my=st.median(x),st.median(y)
        ch=(my-mx)/mx*100 if mx else 0
        print(f"{a}\t{m}\tdev {mx:.0f} [{min(x):.0f}..{max(x):.0f}] n={len(x)}\tbr {my:.0f} [{min(y):.0f}..{max(y):.0f}] n={len(y)}\t{ch:+.0f}%")
