#!/usr/bin/env python3
"""weakcmp.py <dir>: pooled median/min per action for base-*.tsv vs qa-*.tsv"""
import csv, glob, statistics as st, sys, os
d = sys.argv[1]
def rows(side):
    out = []
    for f in sorted(glob.glob(os.path.join(d, f'{side}-*.tsv'))):
        out += [r for r in csv.DictReader(open(f), delimiter='\t') if r['error'] in ('', 'content not found')]
    return out
B, Q = rows('base'), rows('qa')
nb = len(glob.glob(os.path.join(d, 'base-*.tsv'))); nq = len(glob.glob(os.path.join(d, 'qa-*.tsv')))
print(f'launches: dev {nb}, branch {nq}; samples dev {len(B)}, branch {len(Q)}')
keys = ['ui_cpu_ms', 'max_build_ms', 'ui_block_ms', 'reaction_ms', 'lag_run_ms', 'frames', 'max_raster_ms', 'cpu_ms']
acts = list(dict.fromkeys(r['action'] for r in B))
for a in acts:
    print(f'\n### {a}')
    print('| metric | dev median | branch median | Δ median | dev min | branch min | Δ min | n |')
    print('|---|---|---|---|---|---|---|---|')
    for k in keys:
        vb = [float(r[k]) for r in B if r['action'] == a and r[k] not in ('', 'null')]
        vq = [float(r[k]) for r in Q if r['action'] == a and r[k] not in ('', 'null')]
        if not vb or not vq: continue
        mb, mq, nb_, nq_ = st.median(vb), st.median(vq), min(vb), min(vq)
        dm = (mq - mb) / mb * 100 if mb else 0
        dn = (nq_ - nb_) / nb_ * 100 if nb_ else 0
        print(f'| {k} | {mb:.1f} | {mq:.1f} | {dm:+.0f}% | {nb_:.1f} | {nq_:.1f} | {dn:+.0f}% | {len(vb)}/{len(vq)} |')
