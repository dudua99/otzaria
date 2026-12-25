import csv,statistics as st,sys
for path in sys.argv[1:]:
    rows=list(csv.DictReader(open(path),delimiter='\t'))
    for a in ['anchor open','anchor close']:
        r=[x for x in rows if x['action']==a and x['phase'] in('warm','builds') and x['reaction_ms']]
        if not r: print(path,a,'none'); continue
        f=lambda k:[float(x[k]) for x in r if x[k] not in('',None)]
        m=lambda k: round(st.median(f(k)),1) if f(k) else None
        print(path.split('/')[-1],a,'n',len(r),'react',m('reaction_ms'),'maxbuild',m('max_build_ms'),'lag_run',m('lag_run_ms'),'ui_cpu',m('ui_cpu_ms'),'block',m('ui_block_ms'))
