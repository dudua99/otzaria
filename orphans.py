import json, os, re, sys
d = sys.argv[1]
meta = json.load(open(os.path.join(d, 'meta.json')))
live = {s['segment_id'].replace('-', '') for s in meta['segments']}
managed = set(json.load(open(os.path.join(d, '.managed.json'))))
orph = {}
for f in os.listdir(d):
    m = re.match(r'^([0-9a-f]{32})', f)
    if m and m.group(1) not in live and f not in managed:
        orph[f] = os.path.getsize(os.path.join(d, f))
print(f'live segments={len(live)} orphan files={len(orph)} orphan bytes={sum(orph.values())}')
for f, s in sorted(orph.items()): print('  ', f, s)
