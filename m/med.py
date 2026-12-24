import csv,statistics as st,sys
def load(p): return list(csv.DictReader(open(p),delimiter='\t'))
b,a=load(sys.argv[1]),load(sys.argv[2])
keys=['reaction_ms','content_ms','ui_block_ms','ui_cpu_ms','max_build_ms','lag_run_ms','frames','rebuilds','rss_mb','cpu_ms']
for act in ['open nav panel','toc jump']:
  for ph in ['cold','builds']:
    print(f'| {act} | {ph} |')
    for k in keys:
      def m(rows):
        v=[float(x[k]) for x in rows if x['action']==act and x['phase']==ph and x[k]]
        return st.median(v) if v else None
      mb,ma=m(b),m(a)
      if mb is None: continue
      d=f'{(ma-mb)/mb*100:+.0f}%' if mb else ''
      print(f'|  | {k} | {mb:.1f} | {ma:.1f} | {d} |')
