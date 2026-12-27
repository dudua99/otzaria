#!/usr/bin/env python3
"""Per action window: DB worker requests (worker.tsv) and bloc events/changes (bloc.tsv).
usage: split_events.py LEDGER_DIR"""
import collections, sys

d = sys.argv[1]
marks = sorted((int(t), k, n) for t, k, n in
               (l.rstrip('\n').split('\t', 2) for l in open(f'{d}/marks.tsv', encoding='utf-8')))
wins = []
for i, (t, k, n) in enumerate(marks):
    if k == 'act':
        end = next((m[0] for m in marks[i + 1:] if m[1] == 'setup'), 10**20)
        wins.append((n, t, end))

def load(name, cols):
    out = []
    try:
        for l in open(f'{d}/{name}', encoding='utf-8', errors='replace'):
            p = l.rstrip('\n').split('\t')
            if len(p) >= cols:
                out.append(p)
    except FileNotFoundError:
        pass
    return out

worker = load('worker.tsv', 4)
bloc = load('bloc.tsv', 4)
seen = collections.Counter()
for n, a, b in wins:
    seen[n] += 1
    print(f'== {n} [{"cold" if seen[n] == 1 else "warm"}]')
    w = [p for p in worker if a <= int(p[0]) < b]
    g = collections.defaultdict(lambda: [0, 0])
    for p in w:
        key = p[1]
        g[key][0] += 1
        g[key][1] += int(p[2])
    for k, (c, us) in sorted(g.items(), key=lambda x: -x[1][1]):
        print(f'   worker {k:24s} {c:4d}x {us/1000:9.1f} ms (wall, incl. queue)')
    e = collections.Counter((p[1], p[2], p[3]) for p in bloc if a <= int(p[0]) < b)
    for (kind, blc, what), c in sorted(e.items(), key=lambda x: (-x[1])):
        if kind == 'event' or blc == 'TextBookBloc':
            print(f'   {kind:6s} {blc:28s} {what:40s} {c}')
