#!/usr/bin/env python3
"""Waits for the app's main thread to sit in futex (202) for >= MIN ms without
running, then takes its native stack with gdb (also the raster thread's).
usage: catch_stack.py <out.txt> [min_ms] [max_captures]"""
import os, sys, time, subprocess
out = sys.argv[1]; min_ms = float(sys.argv[2]) if len(sys.argv) > 2 else 250; maxc = int(sys.argv[3]) if len(sys.argv) > 3 else 4
def rd(p):
    try:
        with open(p) as f: return f.read()
    except OSError: return ''
pid = None
while pid is None:
    r = subprocess.run(['pgrep', '-x', 'otzaria'], capture_output=True, text=True).stdout.split()
    pid = int(r[0]) if r else None; time.sleep(0.2)
time.sleep(25)  # past launch
caps = 0; since = None; run0 = None
while caps < maxc and os.path.exists(f'/proc/{pid}'):
    sc = rd(f'/proc/{pid}/task/{pid}/syscall').split(' ')[0].strip()
    run = int((rd(f'/proc/{pid}/task/{pid}/schedstat').split() or ['0'])[0])
    now = time.monotonic()
    if sc == '202' and (run0 is None or run - run0 < 1_000_000):
        if since is None: since, run0 = now, run
        elif (now - since) * 1000 >= min_ms:
            g = subprocess.run(['gdb', '-p', str(pid), '-batch', '-nx', '-ex', 'set pagination off',
                                '-ex', 'thread apply all bt 25'], capture_output=True, text=True, timeout=120)
            with open(out, 'a') as f:
                f.write(f'===== capture {caps} at {time.strftime("%H:%M:%S")} after {(now-since)*1000:.0f} ms in futex\n{g.stdout}\n')
            caps += 1; since = None; run0 = None; time.sleep(5)
    else:
        since = None; run0 = None
    time.sleep(0.005)
