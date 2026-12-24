#!/usr/bin/env python3
"""Every 5 ms: wall time, main thread state, syscall nr (+arg0 for futex), main
thread schedstat run/wait ns, sum of CPU ticks of llvmpipe / raster / other
threads, cgroup throttled ns. usage: thread_trace.py <pid> <out.tsv>"""
import os, sys, time
pid = int(sys.argv[1]); out = open(sys.argv[2], 'w')
task = f'/proc/{pid}/task'
def rd(p):
    try:
        with open(p) as f: return f.read()
    except OSError: return ''
cgp = None
for line in rd(f'/proc/{pid}/cgroup').splitlines():
    a = line.split(':')
    if 'cpu' in a[1].split(','):
        cgp = '/sys/fs/cgroup/cpu' + ('' if a[2] == '/' else a[2]) + '/cpu.stat'
out.write('t\tstate\tsyscall\trun_ns\twait_ns\tllvmpipe_ticks\traster_ticks\tworker_ticks\tthrottled_ns\n')
while os.path.exists(task):
    s = rd(f'{task}/{pid}/stat')
    if not s: break
    st = s[s.rindex(')')+2:].split()[0]
    sc = rd(f'{task}/{pid}/syscall').split(' ')[0].strip() if st != 'R' else '-'
    ss = rd(f'{task}/{pid}/schedstat').split()
    g = {'llvmpipe': 0, 'raster': 0, 'worker': 0}
    try: tids = os.listdir(task)
    except OSError: break
    for t in tids:
        x = rd(f'{task}/{t}/stat')
        if not x: continue
        name = x[x.index('(')+1:x.rindex(')')]; f = x[x.rindex(')')+2:].split()
        k = 'llvmpipe' if (name.startswith('llvmpipe') or ':disk' in name) else 'raster' if name.startswith('io.flutter.ras') else 'worker' if name.startswith('DartWorker') else None
        if k: g[k] += int(f[11]) + int(f[12])
    thr = 0
    if cgp:
        for l in rd(cgp).splitlines():
            if l.startswith('throttled_time'): thr = int(l.split()[1])
    out.write(f"{time.time():.4f}\t{st}\t{sc}\t{ss[0] if ss else 0}\t{ss[1] if len(ss)>1 else 0}\t{g['llvmpipe']}\t{g['raster']}\t{g['worker']}\t{thr}\n")
    time.sleep(0.005)
