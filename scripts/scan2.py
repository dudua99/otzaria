import csv, glob, sys, collections, json, re
xdir = sys.argv[1]
base = {}
for f in glob.glob(xdir + '/schemas/Rif_*.json'):
    d = json.load(open(f)); base[d['title']] = d['base_text_titles'][0]['en']
bavli = set(open(sys.argv[2]).read().split('\n')) - {''}
types = collections.Counter(); per = collections.Counter(); rows = []; mish = collections.Counter()
def bookof(cit, text): return text
for f in sorted(glob.glob(xdir + '/links/links*.csv')):
    if 'by_book' in f: continue
    with open(f, newline='', encoding='utf-8') as fh:
        r = csv.reader(fh); next(r)
        for n, row in enumerate(r, 2):
            c1, c2, t, t1, t2 = row[:5]
            for rt, ot in ((t1, t2), (t2, t1)):
                if rt in base and (ot in bavli or ot.startswith('Mishnah ')):
                    same = ot == base[rt]
                    kind = 'bavli' if ot in bavli else 'mishnah'
                    types[(kind, t or '<blank>', same)] += 1
                    if not same and t == 'commentary':
                        rows.append({'file': f.split('/')[-1], 'line': n, 'row': row[:11], 'tractate': ot, 'rif': rt, 'rifBase': base[rt], 'kind': kind,
                                     'tractateHasRif': ot in base.values()})
                        per[(kind, ot, rt)] += 1
for k, v in sorted(types.items()): print(k, v)
print('cross commentary rows', len(rows), 'bavli', sum(1 for x in rows if x['kind']=='bavli'), 'of which tractate has own Rif', sum(1 for x in rows if x['kind']=='bavli' and x['tractateHasRif']))
for k, v in per.most_common(12): print(k, v)
json.dump(rows, open(sys.argv[3], 'w'), ensure_ascii=False, indent=0)
