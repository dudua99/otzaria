#!/usr/bin/env python3
"""CPU samples of the main isolate per measured action of an action-probe run.

Usage: vm_profile_actions.py <app.log> <out-dir> [action substring ...]
Tails app.log of a running probe launch, connects to the VM service it prints,
and for every "<action>: act" line takes the CPU samples of the UI isolate until
the matching result line. Writes <out-dir>/<action>.<phase>.txt with the top
functions by self and by inclusive samples (Dart frames only).
"""
import collections
import json
import os
import re
import sys
import time

import websocket

log_path, out_dir = sys.argv[1], sys.argv[2]
wanted = sys.argv[3:]
os.makedirs(out_dir, exist_ok=True)


def wait_for_uri():
    while True:
        if os.path.exists(log_path):
            m = re.search(r"VM service is listening on (http://\S+)", open(log_path, errors="replace").read())
            if m:
                return m.group(1)
        time.sleep(0.5)


uri = wait_for_uri()
ws_uri = uri.replace("http://", "ws://").rstrip("/") + "/ws"
ws = websocket.create_connection(ws_uri, timeout=120)
_id = 0


def call(method, **params):
    global _id
    _id += 1
    ws.send(json.dumps({"jsonrpc": "2.0", "id": str(_id), "method": method, "params": params}))
    while True:
        r = json.loads(ws.recv())
        if r.get("id") == str(_id):
            if "error" in r:
                raise RuntimeError(r["error"])
            return r["result"]


vm = call("getVM")
iso = [i for i in vm["isolates"] if i.get("name", "").startswith("main")] or vm["isolates"]
iso_id = iso[0]["id"]
call("setFlag", name="profile_period", value="250")
call("setFlag", name="profiler", value="true")


def now():
    return call("getVMTimelineMicros")["timestamp"]


def report(name, t0, t1):
    s = call("getCpuSamples", isolateId=iso_id, timeOriginMicros=t0, timeExtentMicros=t1 - t0)
    fns = s["functions"]

    def fname(i):
        f = fns[i]["function"]
        n = f.get("name", "?")
        owner = f.get("owner") or {}
        on = owner.get("name") if isinstance(owner, dict) else None
        lib = ""
        loc = f.get("location") or {}
        sc = loc.get("script") or {}
        lib = (sc.get("uri") or "").replace("package:otzaria/", "")
        return f"{on + '.' if on else ''}{n}  [{lib}]"

    self_c = collections.Counter()
    incl_c = collections.Counter()
    for smp in s["samples"]:
        st = smp.get("stack", [])
        if not st:
            continue
        self_c[st[0]] += 1
        for i in set(st):
            incl_c[i] += 1
    total = len(s["samples"])
    with open(os.path.join(out_dir, re.sub(r"[^\w.-]+", "_", name) + ".txt"), "w") as o:
        o.write(f"{name}: {total} samples over {(t1 - t0) / 1000:.0f} ms (period 250us)\n\n## inclusive (otzaria frames)\n")
        for i, n in incl_c.most_common(400):
            fn = fname(i)
            if "otzaria" in json.dumps(fns[i]["function"].get("location", {})) or "[lib/" in fn or "package:otzaria" in fn:
                o.write(f"{n:6d} {100 * n / max(total, 1):5.1f}%  {fn}\n")
        o.write("\n## inclusive (all)\n")
        for i, n in incl_c.most_common(60):
            o.write(f"{n:6d} {100 * n / max(total, 1):5.1f}%  {fname(i)}\n")
        o.write("\n## self\n")
        for i, n in self_c.most_common(40):
            o.write(f"{n:6d} {100 * n / max(total, 1):5.1f}%  {fname(i)}\n")


import datetime
def wall_us(ts):
    d=datetime.datetime.now(datetime.timezone.utc).date()
    h,m,rest=ts.split(':'); sec=float(rest)
    t=datetime.datetime(d.year,d.month,d.day,int(h),int(m),tzinfo=datetime.timezone.utc).timestamp()+sec
    return int(t*1e6)
_off = now() - int(time.time()*1e6)
act_re = re.compile(r"\[action-probe\] (\S+) (.+): act$")
res_re = re.compile(r"\[action-probe\] \S+ (.+?) ((?:cold|warm|builds)#\d+) ")
pos = 0
current = None
while True:
    with open(log_path, errors="replace") as f:
        f.seek(pos)
        chunk = f.read()
        pos = f.tell()
    for line in chunk.splitlines():
        m = act_re.search(line)
        if m:
            name = m.group(2)
            if not wanted or any(w in name for w in wanted):
                current = (name, wall_us(m.group(1)) + _off)
            continue
        m = res_re.search(line)
        if m and current and m.group(1) == current[0]:
            c = re.search(r"content=([0-9.]+)", line)
            end = wall_us(re.search(r"\[action-probe\] (\S+)", line).group(1)) + _off
            report(f"{current[0]}.{m.group(2)}", current[1], end)
            current = None
        if "[action-probe]" in line and line.rstrip().endswith(" done"):
            sys.exit(0)
    time.sleep(0.05)
