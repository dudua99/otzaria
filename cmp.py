import csv,statistics as st,sys
def load(p): return list(csv.DictReader(open(p),delimiter='\t'))
b,a=load(sys.argv[1]),load(sys.argv[2]); act=sys.argv[3]
keys=['reaction_ms','ui_block_ms','ui_cpu_ms','max_build_ms','max_raster_ms','lag_run_ms','lag_wait_ms','frames','cpu_ms','rss_mb']
for ph in ['cold','warm','all']:
  print(f'| {ph} | before | after | |')
  for k in keys:
    def m(rows):
      v=[float(x[k]) for x in rows if x['action']==act and (ph=='all' or x['phase']==ph) and x[k] and not x['error']]
      return (st.median(v),len(v)) if v else (None,0)
    (mb,nb),(ma,na)=m(b),m(a)
    if mb is None: continue
    print(f'| {k} | {mb:.1f} | {ma:.1f} | {(ma-mb)/mb*100:+.0f}% | n={nb}/{na}')
