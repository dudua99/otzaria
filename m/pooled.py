import csv,statistics as st,sys
act=sys.argv[3]
for k in ['ui_cpu_ms','max_build_ms','cpu_ms','lag_run_ms','frames','ui_block_ms']:
  v=[]
  for p in sys.argv[1:3]:
    v.append(st.median([float(r[k]) for r in csv.DictReader(open(p),delimiter='\t') if r['action']==act and r[k]]))
  print(f'| {k} | {v[0]:.1f} | {v[1]:.1f} | {(v[1]-v[0])/v[0]*100:+.0f}% |')
