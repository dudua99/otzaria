#!/usr/bin/env python3
# classify.py <tag>.events <tag>.results : one row per double click with the
# reason of each lost one: (a) events missing, (c) gap outside the recognizer's
# rules by the events' own timestamps, (b) delivered late (dispatch gap > 300 ms
# while the event timestamps say < 300 ms), ? = none of these.
import re, sys
ev, res = sys.argv[1], sys.argv[2]
ok = {}
for l in open(res, encoding='utf-8', errors='replace'):
    m = re.search(r'xdo (\d+) gap=(\d+).* ok=(\w+)', l)
    if m: ok[int(m.group(1))] = (int(m.group(2)), m.group(3) == 'true')
it = {}; cur = None; frames = []
for l in open(ev):
    p = l.split()
    if not p: continue
    if p[0] == 'R': cur = int(p[1]); it[cur] = []
    elif p[0] == 'E': cur = None
    elif p[0] == 'P' and cur is not None: it[cur].append((int(p[1]), int(p[2]), p[3], p[4]))
    elif p[0] == 'F': frames.append((int(p[1]), int(p[2]), int(p[3]), int(p[4])))
print('i\tgap\tok\tclass\tts_up1_down2_ms\tdispatch_up1_down2_ms\tdown2_delay_ms\tlongest_build_in_window_ms\tdown1_down2_ts_ms\tdown1_down2_dispatch_ms')
cnt = {}
for i in sorted(ok):
    gap, good = ok[i]
    ps = [e for e in it.get(i, []) if e[2] in ('PointerDownEvent', 'PointerUpEvent')]
    downs = [e for e in ps if e[2] == 'PointerDownEvent']; ups = [e for e in ps if e[2] == 'PointerUpEvent']
    cls = 'ok' if good else '?'
    tsg = dg = dl = lb = dn = dd = ''
    if len(downs) >= 2 and len(ups) >= 1:
        d1, u1, d2 = downs[0], ups[0], downs[1]
        tsg = (d2[1] - u1[1]) / 1000; dg = (d2[0] - u1[0]) / 1000
        dn = (d2[1] - d1[1]) / 1000
        dd = (d2[0] - d1[0]) / 1000
        dl = round(dg - tsg, 1)
        lb = max([ (f[1]-f[0])/1000 for f in frames if f[1] > u1[0] and f[0] < d2[0] ] or [0])
        if not good:
            if tsg > 300 or dn < 40: cls = 'c'
            elif dg > 300 or dd < 40: cls = 'b'
    elif not good:
        cls = 'a'
    cnt[cls] = cnt.get(cls, 0) + 1
    print(f'{i}\t{gap}\t{good}\t{cls}\t{tsg}\t{dg}\t{dl}\t{lb}\t{dn}\t{dd}')
print('# counts', cnt, file=sys.stderr)
