import csv,statistics as st,sys
d={}
for r in csv.DictReader(open(sys.argv[1]),delimiter='\t'):
    if r['error']: continue
    d.setdefault((r['action'],r['phase']),[]).append(r)
print('| action | phase | n | content ms | ui_block ms | max_build ms | ui_cpu ms |')
print('|---|---|---|---|---|---|---|')
for (a,p),rows in d.items():
    m=lambda c: '%d'%st.median(float(x[c]) for x in rows if x[c] not in ('','null'))
    print(f'| {a} | {p} | {len(rows)} | {m("content_ms")} | {m("ui_block_ms")} | {m("max_build_ms")} | {m("ui_cpu_ms")} |')
