# Samples per-thread CPU (utime+stime) of the newest 'otzaria' process every
# 0.5 s; prints wall time, thread name and delta ms when a thread used >20 ms.
import os, sys, time, glob
HZ = os.sysconf('SC_CLK_TCK')
def pid():
    best = None
    for p in glob.glob('/proc/[0-9]*'):
        try:
            if open(p + '/comm').read().strip() == 'otzaria':
                st = os.stat(p).st_ctime
                if best is None or st > best[0]: best = (st, p)
        except Exception: pass
    return best and best[1]
prev = {}
out = open(sys.argv[1], 'a')
end = time.time() + float(sys.argv[2])
while time.time() < end:
    p = pid()
    if not p: time.sleep(0.5); continue
    now = time.strftime('%H:%M:%S', time.localtime()) + '.%d' % (int(time.time()*10) % 10)
    cur = {}
    for t in glob.glob(p + '/task/*'):
        try:
            f = open(t + '/stat').read()
            name = f[f.index('(')+1:f.rindex(')')]
            parts = f[f.rindex(')')+2:].split()
            cur[(p, t, name)] = (int(parts[11]) + int(parts[12])) * 1000 / HZ
        except Exception: pass
    for k, v in cur.items():
        d = v - prev.get(k, v)
        if d > 20: out.write(f'{now}\t{k[2]}\t{k[1].rsplit("/",1)[1]}\t{d:.0f}\n')
    out.flush()
    prev = cur
    time.sleep(0.5)
