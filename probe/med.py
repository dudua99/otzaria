import csv,sys,statistics as st
rows=list(csv.DictReader(open(sys.argv[1]),delimiter='\t'))
acts=[]
for r in rows:
    if r['action'] not in acts: acts.append(r['action'])
def med(vals):
    v=[float(x) for x in vals if x not in ('',None)]
    return round(st.median(v),1) if v else ''
print('action|n|react_ms|ui_block_ms|ui_cpu_ms|max_build_ms|write_kb|syscw|widgets_built')
for a in acts:
    rs=[r for r in rows if r['action']==a]
    t=[r for r in rs if not r['phase'].startswith('builds')]
    b=[r for r in rs if r['phase'].startswith('builds')]
    print('|'.join(map(str,[a,len(t),med(r['reaction_ms'] for r in t),med(r['ui_block_ms'] for r in t),med(r['ui_cpu_ms'] for r in t),med(r['max_build_ms'] for r in t),med(r['write_kb'] for r in rs),med(r['syscw'] for r in rs),med(r['rebuilds'] for r in b)])))
