import csv,sys,statistics as st
cols=['reaction_ms','content_ms','ui_block_ms','cpu_ms','ui_cpu_ms','max_build_ms','lag_run_ms','lag_wait_ms','frames','rebuilds']
for path in sys.argv[1:]:
    rows=list(csv.DictReader(open(path),delimiter='\t'))
    print('##',path, 'n=',len(rows))
    groups={}
    for r in rows:
        if r['phase']=='builds': continue
        tgt='to_ibn_ezra' if int(r['rep'])%2==0 else 'to_ramban'
        groups.setdefault(tgt,[]).append(r)
    groups['all']=[r for r in rows if r['phase']!='builds']
    print('group\tn\t'+'\t'.join(cols))
    for g,rs in groups.items():
        out=[]
        for c in cols:
            v=[float(r[c]) for r in rs if r.get(c) not in (None,'','null','-')]
            out.append('%.0f'%st.median(v) if v else '-')
        print(g+'\t'+str(len(rs))+'\t'+'\t'.join(out))
    b=[r for r in rows if r['phase']=='builds']
    if b: print('builds rows rebuilds:',[r['rebuilds'] for r in b])
