#!/usr/bin/env python3
import json, glob, statistics as st, os, sys
base = sys.argv[1] if len(sys.argv) > 1 else '/home/user/probe/runs'
def med(xs): return st.median(xs) if xs else None
rows = {}
for d in sorted(glob.glob(base + '/*-*-[0-9]')):
    kind = os.path.basename(d).rsplit('-', 1)[0]
    try: p = json.load(open(d + '/probe.json'))
    except Exception: continue
    m = {}
    try: m = json.load(open(d + '/mem.json'))
    except Exception: pass
    rss = {}
    try:
        for l in open(d + '/rss.txt'): k, v = l.split(':'); rss[k] = int(v.split()[0]) // 1024
    except Exception: pass
    rows.setdefault(kind, []).append((p, m, rss))
print('| run kind | n | reveal ms | tz sync ms | acronyms sync ms | aramaic sync ms | laaz sync ms | fonts sync ms (max cb) | fonts wall ms | acr wall ms | heap after GC MB | RSS MB |')
print('|---|---|---|---|---|---|---|---|---|---|---|---|')
for kind, rs in rows.items():
    def g(name, key, scale=1000):
        return med([r[0][name][key] / scale for r in rs if name in r[0]])
    def wall(name):
        return med([r[0][name]['end_ms'] - r[0][name]['start_ms'] for r in rs if name in r[0] and 'end_ms' in r[0][name]])
    heap = med([r[1]['heap']['heapUsage'] / 2**20 for r in rs if r[1].get('heap')])
    rssv = med([r[2].get('VmRSS', 0) for r in rs if r[2]])
    f = lambda x: '-' if x is None else (f'{x:.1f}' if isinstance(x, float) else str(x))
    print(f"| {kind} | {len(rs)} | {f(med([r[0]['REVEAL']['at_ms'] for r in rs if 'REVEAL' in r[0]]))} | {f(g('tz','sync_us'))} | {f(g('dict.acronyms','sync_us'))} | {f(g('dict.aramaic','sync_us'))} | {f(g('dict.laaz','sync_us'))} | {f(g('fonts','sync_us'))} ({f(g('fonts','max_us'))}) | {f(wall('fonts'))} | {f(wall('dict.acronyms'))} | {f(heap)} | {f(rssv)} |")
print()
print('raw per run (heap MB):')
for kind, rs in rows.items():
    print(kind, [round(r[1]['heap']['heapUsage'] / 2**20, 1) for r in rs if r[1].get('heap')])
# class diff none vs acr,ara and vs fonts
def classes(kind):
    out = {}
    for r in rows.get(kind, []):
        for c, (b, n) in r[1].get('classes', {}).items(): out.setdefault(c, []).append(b)
    return {c: med(v) / 2**20 for c, v in out.items()}
a = classes('normal-none')
for other in ('normal-acr,ara', 'normal-fonts'):
    b = classes(other)
    print(f'\nclass diff none - {other} (MB, |diff| > 0.3):')
    for c in sorted(set(a) | set(b), key=lambda c: -(a.get(c, 0) - b.get(c, 0))):
        d = a.get(c, 0) - b.get(c, 0)
        if abs(d) > 0.3: print(f'  {c}: {d:+.1f}')
