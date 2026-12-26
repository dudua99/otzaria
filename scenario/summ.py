import csv, glob, statistics, sys
CPU = sys.argv[1] if len(sys.argv) > 1 else 'weak'
def load(side):
    rows=[]
    for f in sorted(glob.glob(f'/home/user/bwres/{side}-{CPU}-*.tsv')):
        for r in csv.DictReader(open(f,encoding='utf-8'),delimiter='\t'):
            if r['cpu']=='cpu': continue
            r['_file']=f; rows.append(r)
    return rows
def med(v): return statistics.median(v) if v else float('nan')
b,a=load('before'),load('after')
print('launches before/after:', len({r['_file'] for r in b}), len({r['_file'] for r in a}))
print('errors:', [ (r['_file'],r['action'],r['error']) for r in b+a if r['error']])
for act in ['history caret','history select all','library field click']:
    print('\n##',act)
    for m in ['max_build_ms','ui_cpu_ms','reaction_ms','ui_block_ms']:
        def vals(rows): return [float(r[m]) for r in rows if r['action']==act and r['phase'] in('cold','warm') and r[m] not in ('',None)]
        vb,va=vals(b),vals(a)
        if not vb: continue
        mb,ma=med(vb),med(va)
        print(f'{m}: before {mb:.1f} [{min(vb):.1f}..{max(vb):.1f}] n={len(vb)} -> after {ma:.1f} [{min(va):.1f}..{max(va):.1f}] n={len(va)}  delta {ma-mb:+.1f} ({(ma-mb)/mb*100:+.0f}%)')
    def rb(rows): return sorted(int(float(r['rebuilds'])) for r in rows if r['action']==act and r['phase']=='builds' and r['rebuilds'])
    print('rebuilds (builds rep): before', rb(b), '-> after', rb(a))
