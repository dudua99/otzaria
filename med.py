import csv,sys,statistics as st
def load(p):
    rows=list(csv.DictReader(open(p),delimiter='\t'))
    return rows
for p in sys.argv[1:]:
    rows=load(p)
    keys=sorted({(r['action'],r['phase']) for r in rows})
    for a,ph in keys:
        rs=[r for r in rows if r['action']==a and r['phase']==ph]
        def med(c):
            v=[float(r[c]) for r in rs if r.get(c) not in (None,'','null')]
            return f"{st.median(v):.1f}" if v else '-'
        print(p.split('/')[-1],a,ph,len(rs),'max_build',med('max_build_ms'),'ui_cpu',med('ui_cpu_ms'),'reaction',med('reaction_ms'),'lag_run',med('lag_run_ms'))
