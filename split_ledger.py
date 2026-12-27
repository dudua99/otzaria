#!/usr/bin/env python3
"""Splits the SQL ledger ($LEDGER_DIR/sql-*.tsv) by the scenario marks (marks.tsv).
usage: split_ledger.py LEDGER_DIR [--detail ACTION_SUBSTR]
Per action window (act mark -> next setup mark): statements, rows, ms, grouped by
normalised SQL (numbers / quoted strings / IN-lists folded)."""
import collections, glob, re, sys

d = sys.argv[1]
detail = sys.argv[sys.argv.index('--detail') + 1] if '--detail' in sys.argv else None
marks = []
for line in open(f'{d}/marks.tsv', encoding='utf-8'):
    t, kind, name = line.rstrip('\n').split('\t', 2)
    marks.append((int(t), kind, name))
marks.sort()
rows = []
for f in glob.glob(f'{d}/sql-*.tsv'):
    for line in open(f, encoding='utf-8', errors='replace'):
        p = line.rstrip('\n').split('\t', 5)
        if len(p) < 6:
            continue
        rows.append((int(p[0]), p[1], p[2], int(p[3]), int(p[4]), p[5]))
rows.sort()

def norm(sql):
    s = re.sub(r"'(?:[^']|'')*'", "?", sql)
    s = re.sub(r"\b\d+\b", "N", s)
    s = re.sub(r"\((\s*[?N]\s*,)+\s*[?N]\s*\)", "(?,..)", s)
    return s[:220]

windows = []
for i, (t, kind, name) in enumerate(marks):
    if kind != 'act':
        continue
    end = next((m[0] for m in marks[i + 1:] if m[1] in ('setup',)), 10**20)
    windows.append((name, t, end))

seen = collections.Counter()
for name, a, b in windows:
    seen[name] += 1
    rep = 'cold' if seen[name] == 1 else f'warm{seen[name]-1}'
    w = [r for r in rows if a <= r[0] < b]
    g = collections.defaultdict(lambda: [0, 0, 0, set()])
    for r in w:
        k = norm(r[5])
        g[k][0] += 1
        g[k][1] += r[4] if r[4] > 0 else 0
        g[k][2] += r[3]
        g[k][3].add(r[1])
    tot_ms = sum(r[3] for r in w) / 1000
    print(f'== {name} [{rep}] window {(b-a)/1e6 if b < 10**19 else -1:.1f}s: {len(w)} statements, '
          f'{sum(max(r[4],0) for r in w)} rows, {tot_ms:.0f} ms in sqlite')
    for k, (n, rr, us, iso) in sorted(g.items(), key=lambda x: -x[1][2])[:25 if detail and detail in name else 12]:
        print(f'   {n:5d}x {rr:7d} rows {us/1000:8.1f} ms  [{",".join(sorted(iso))[:30]}]  {k}')
