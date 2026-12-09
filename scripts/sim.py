import csv, glob, sys, collections, json, os
xdir = sys.argv[1]
schemas = {}
for f in glob.glob(xdir + '/schemas/*.json'):
    try: d = json.load(open(f))
    except Exception: continue
    schemas[d.get('title')] = d
def meta(t):
    d = schemas.get(t) or {}
    return dict(dep=d.get('dependence'), cats=d.get('categories') or [], base=[b['en'] for b in d.get('base_text_titles') or []], coll=(d.get('collective_title') or {}).get('en'))
rif = {t for t, d in schemas.items() if (d.get('collective_title') or {}).get('en') == 'Rif'}
print('Rif volumes', len(rif))
res = collections.Counter(); samples = collections.defaultdict(list)
for f in sorted(glob.glob(xdir + '/links/links*.csv')):
    if 'by_book' in f: continue
    with open(f, newline='', encoding='utf-8') as fh:
        r = csv.reader(fh); next(r)
        for n, row in enumerate(r, 2):
            c1, c2, t, t1, t2 = row[:5]
            if t != 'commentary': continue
            for rt, ot in ((t1, t2), (t2, t1)):
                if rt not in rif: continue
                v = meta(rt); o = meta(ot)
                if ot in v['base']: res[('own base', )] += 1; continue
                if rt in o['base']: res[('other declares the Rif volume as base', o['dep'])] += 1; continue
                key = ('NOT base either way', 'other.dep=%s' % o['dep'], 'cat0=%s' % (o['cats'][:2]), 'other is rif' if ot in rif else '')
                res[key] += 1
                if len(samples[key]) < 4: samples[key].append((f.split('/')[-1], n, c1, c2))
for k, v in sorted(res.items(), key=lambda kv: -kv[1]): print(v, k, samples.get(k, [])[:3])
