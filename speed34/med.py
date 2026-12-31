import csv, sys, statistics as st
from collections import OrderedDict
rows=[r for f in sys.argv[1:] for r in csv.DictReader(open(f),delimiter='\t')]
cols=['content_ms','quiet_ms','ui_cpu_ms','max_build_ms','lag_run_ms','frames','cpu_ms','rebuilds']
by=OrderedDict()
for r in rows:
    if r['phase']=='cold' or r['error']: continue
    by.setdefault((r['cpu'],r['action']),[]).append(r)
print('cpu\taction\tn\t'+'\t'.join(cols))
for (cpu,a),rs in by.items():
    out=[]
    for c in cols:
        v=[float(x[c]) for x in rs if x[c] not in ('',None)]
        out.append('%.0f'%st.median(v) if v else '-')
    print(f'{cpu}\t{a}\t{len(rs)}\t'+'\t'.join(out))
