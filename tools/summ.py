import csv, sys, statistics as st
for path in sys.argv[1:]:
    rows = [r for r in csv.DictReader(open(path), delimiter='\t') if r['cpu'] != 'cpu' and r['phase'] != 'builds']
    acts = {}
    for r in rows: acts.setdefault(r['action'], []).append(r)
    print(f'## {path}')
    print('action\tn\tui_block med [min..max]\tsamples >300ms\tlongest gap: ui ran / waited / throttled (median)\tui_cpu_ms med\tmax_build med\treaction med\tcontent med')
    for a, rs in acts.items():
        f = lambda k: [float(r[k]) for r in rs if r.get(k) not in (None, '')]
        b = f('ui_block_ms')
        med = lambda k: (f"{st.median(f(k)):.0f}" if f(k) else '-')
        print(f"{a}\t{len(rs)}\t{st.median(b):.0f} [{min(b):.0f}..{max(b):.0f}]\t{sum(1 for x in b if x>300)}\t{med('lag_run_ms')} / {med('lag_wait_ms')} / {med('lag_throttled_ms')}\t{med('ui_cpu_ms')}\t{med('max_build_ms')}\t{med('reaction_ms')}\t{med('content_ms')}")
