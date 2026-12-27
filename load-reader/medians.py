import csv, statistics, sys
cols = ['ui_cpu_ms','max_build_ms','ui_block_ms','cpu_ms','frames_over50','lag_run_ms','rss_mb','read_kb']
for f in sys.argv[1:]:
    rows = list(csv.DictReader(open(f), delimiter='\t'))
    out = []
    for c in cols:
        v = [float(r[c]) for r in rows if r.get(c) not in (None, '', 'null')]
        out.append(f"{c}={statistics.median(v):.0f} [{min(v):.0f}..{max(v):.0f}]" if v else f"{c}=-")
    print(f"{f.split('/')[-1]} n={len(rows)}: " + ' '.join(out))
