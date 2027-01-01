#!/usr/bin/env python3
"""Run the Otzaria binary on $DISPLAY and record CPU per thread name per phase.
usage: idle_probe.py <binary> <out.json> <phases e.g. launch:60,idle:600,hidden:300>"""
import os, sys, time, json, subprocess, collections
binary, out, phases = sys.argv[1], sys.argv[2], sys.argv[3]
HZ = os.sysconf('SC_CLK_TCK')
env = dict(os.environ); env.pop('RUST_BACKTRACE', None); env.pop('RUST_LIB_BACKTRACE', None)
log = open(out + '.app.log', 'w')
p = subprocess.Popen([binary], stdout=log, stderr=subprocess.STDOUT, env=env)
def sample():
    res = collections.Counter(); wake = collections.Counter()
    try:
        for t in os.listdir(f'/proc/{p.pid}/task'):
            try:
                st = open(f'/proc/{p.pid}/task/{t}/stat').read()
                name = st[st.index('(')+1:st.rindex(')')]
                f = st[st.rindex(')')+2:].split()
                res[name] += (int(f[11]) + int(f[12])) * 1000 // HZ
                for l in open(f'/proc/{p.pid}/task/{t}/status'):
                    if l.startswith('voluntary_ctxt_switches'): wake[name] += int(l.split()[1])
            except FileNotFoundError: pass
        io = {}
        for l in open(f'/proc/{p.pid}/io'):
            k, v = l.split(':'); io[k] = int(v)
        rss = int([l for l in open(f'/proc/{p.pid}/status') if l.startswith('VmRSS')][0].split()[1]) // 1024
    except FileNotFoundError:
        return None
    return res, wake, rss, io
result = []
for ph in phases.split(','):
    name, secs = ph.split(':'); secs = int(secs)
    if name == 'hidden':
        subprocess.run('for w in $(xdotool search --classname otzaria); do xdotool windowminimize $w; done', shell=True)
        time.sleep(2)
    a = sample(); t0 = time.time()
    time.sleep(secs)
    b = sample()
    if a is None or b is None: result.append({'phase': name, 'error': 'process gone'}); break
    cpu = {k: b[0][k] - a[0].get(k, 0) for k in b[0] if b[0][k] - a[0].get(k, 0) > 0}
    wk = {k: b[1][k] - a[1].get(k, 0) for k in b[1] if b[1][k] - a[1].get(k, 0) > 0}
    dt = time.time() - t0
    result.append({'phase': name, 'seconds': round(dt, 1), 'cpu_ms_total': sum(cpu.values()),
                   'cpu_pct_of_core': round(sum(cpu.values()) / (dt * 10), 3),
                   'cpu_ms_by_thread': dict(sorted(cpu.items(), key=lambda x: -x[1])),
                   'wakeups_by_thread': dict(sorted(wk.items(), key=lambda x: -x[1])[:15]),
                   'io': {k: b[3][k] - a[3].get(k, 0) for k in ('rchar', 'syscr', 'read_bytes', 'wchar', 'syscw', 'write_bytes')},
                   'rss_mb_end': b[2]})
    print(json.dumps(result[-1], ensure_ascii=False), flush=True)
p.terminate()
try: p.wait(10)
except Exception: p.kill()
json.dump(result, open(out, 'w'), ensure_ascii=False, indent=1)
