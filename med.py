import csv,sys,statistics as st
def load(p):
    r=list(csv.DictReader(open(p),delimiter='\t'))
    return r
cols=['reaction_ms','content_ms','ui_block_ms','lag_run_ms','lag_wait_ms','ui_cpu_ms','max_build_ms','max_raster_ms','frames','cpu_ms']
for p in sys.argv[1:]:
    r=load(p)
    for ph in ('cold','warm'):
        rows=[x for x in r if x['phase']==ph and not x['error']]
        out=[]
        for c in cols:
            v=[float(x[c]) for x in rows if x[c] not in ('',None)]
            out.append(f"{c}={st.median(v):.1f}" if v else f"{c}=-")
        print(p.split('/')[-1],ph,len(rows),' '.join(out))
