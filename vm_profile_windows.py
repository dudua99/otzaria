#!/usr/bin/env python3
"""CPU samples of every isolate for the windows a scenario prints.

Usage: vm_profile_windows.py <app.log> <out-dir>
Tails app.log of a running action-probe launch, connects to the VM service it
prints, and for every line `TLWIN <name> <t0> <t1>` (dart:developer
Timeline.now micros, the clock of the VM timeline) writes
<out-dir>/<name>.<n>.txt: per isolate, the top functions by inclusive and by
self samples. Exits at the probe's "done" line.
"""
import collections
import json
import os
import re
import sys
import time

import websocket

log_path, out_dir = sys.argv[1], sys.argv[2]
os.makedirs(out_dir, exist_ok=True)

while True:
    if os.path.exists(log_path):
        m = re.search(r"VM service is listening on (http://\S+)", open(log_path, errors="replace").read())
        if m:
            uri = m.group(1)
            break
    time.sleep(0.2)

ws = None
_id = 0


def connect():
    global ws
    ws = websocket.create_connection(uri.replace("http://", "ws://").rstrip("/") + "/ws", timeout=120)


connect()


def call(method, **params):
    try:
        return _call(method, **params)
    except websocket.WebSocketException:
        # the service drops the connection on some isolates: reconnect once
        connect()
        return _call(method, **params)


def _call(method, **params):
    global _id
    _id += 1
    ws.send(json.dumps({"jsonrpc": "2.0", "id": str(_id), "method": method, "params": params}))
    while True:
        r = json.loads(ws.recv())
        if r.get("id") == str(_id):
            if "error" in r:
                raise RuntimeError(r["error"])
            return r["result"]


for flag, value in (("profile_period", "250"), ("profiler", "true")):
    try:
        call("setFlag", name=flag, value=value)
    except Exception as e:  # noqa: BLE001
        print("setFlag", flag, e, file=sys.stderr)


def fname(f):
    n = f.get("name", "?")
    owner = f.get("owner") or {}
    on = owner.get("name") if isinstance(owner, dict) else None
    loc = f.get("location") or {}
    uri = ((loc.get("script") or {}).get("uri") or "").replace("package:otzaria/", "")
    return f"{on + '.' if on else ''}{n}  [{uri}]"


def report(name, t0, t1):
    out = []
    isolates = call("getVM")["isolates"]
    # the main isolate first: a dropped connection must not cost it
    isolates.sort(key=lambda i: 0 if i.get("name", "").startswith("main") else 1)
    for iso in isolates:
        # getCpuSamples on this isolate stops the VM service (seen 30.12)
        if "book search" in iso.get("name", ""):
            continue
        try:
            s = call("getCpuSamples", isolateId=iso["id"], timeOriginMicros=t0, timeExtentMicros=t1 - t0)
        except Exception as e:  # noqa: BLE001
            out.append(f"# {iso.get('name')}: {e}\n")
            continue
        samples = s.get("samples", [])
        if not samples:
            continue
        fns = s["functions"]
        self_c, incl_c = collections.Counter(), collections.Counter()
        for smp in samples:
            st = smp.get("stack", [])
            if not st:
                continue
            self_c[st[0]] += 1
            for i in set(st):
                incl_c[i] += 1
        total = len(samples)
        out.append(f"# isolate {iso.get('name')}: {total} samples ({total * 0.25:.0f} ms at 250us)\n## inclusive\n")
        for i, n in incl_c.most_common(120):
            out.append(f"{n:6d} {100 * n / total:5.1f}%  {fname(fns[i]['function'])}\n")
        out.append("## self\n")
        for i, n in self_c.most_common(40):
            out.append(f"{n:6d} {100 * n / total:5.1f}%  {fname(fns[i]['function'])}\n")
        out.append("\n")
    with open(os.path.join(out_dir, re.sub(r"[^\w.-]+", "_", name) + ".txt"), "w") as o:
        o.write(f"{name}: window {(t1 - t0) / 1000:.0f} ms\n\n")
        o.writelines(out)


win_re = re.compile(r"TLWIN (.+) (\d+) (\d+)\s*$")
pos, n = 0, collections.Counter()
while True:
    with open(log_path, errors="replace") as f:
        f.seek(pos)
        chunk = f.read()
        pos = f.tell()
    for line in chunk.splitlines():
        m = win_re.search(line)
        if m:
            name = m.group(1)
            report(f"{name}.{n[name]}", int(m.group(2)), int(m.group(3)) + 50000)
            n[name] += 1
        if "[action-probe]" in line and line.rstrip().endswith(" done"):
            sys.exit(0)
    time.sleep(0.05)
