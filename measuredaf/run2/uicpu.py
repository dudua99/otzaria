import csv, sys, statistics as st
for f in sys.argv[1:]:
    rows = list(csv.DictReader(open(f), delimiter='\t'))
    acts = {}
    for r in rows:
        if r.get('error'): continue
        acts.setdefault((r['action'], 'cold' if r['phase']=='cold' else 'warm'), []).append(r)
    for (a, ph), rs in acts.items():
        def med(k):
            v=[float(x[k]) for x in rs if x.get(k)]
            return round(st.median(v),1) if v else None
        print(f.split('/')[-1], a, ph, 'n', len(rs), 'ui_cpu', med('ui_cpu_ms'), 'cpu', med('cpu_ms'), 'content', med('content_ms'), 'block', med('ui_block_ms'), 'max_build', med('max_build_ms'))
