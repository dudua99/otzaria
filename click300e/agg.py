#!/usr/bin/env python3
# agg.py <cls files...>: per side totals and the lost clicks by class and gap
import sys, collections
side = collections.defaultdict(lambda: collections.Counter()); lost = collections.defaultdict(list)
for f in sys.argv[1:]:
    tag = f.split('/')[-1].replace('.cls', '')
    s = tag.rsplit('-weak', 1)[0].rsplit('-normal', 1)[0]
    for l in open(f):
        p = l.rstrip('\n').split('\t')
        if not p[0].isdigit(): continue
        side[s]['n'] += 1; side[s][p[3]] += 1
        if p[2] == 'False': lost[s].append(f'{tag}:{p[1]}ms={p[3]}')
for s in side:
    c = side[s]; print(f"{s}: opened {c['ok']}/{c['n']}  b={c['b']} c={c['c']} a={c['a']} ?={c['?']}")
    print('   lost:', ' '.join(lost[s]))
