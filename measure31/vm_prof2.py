import collections, json, os, re, sys, time
import websocket
log_path, out_dir = sys.argv[1], sys.argv[2]
os.makedirs(out_dir, exist_ok=True)
def wait_for_uri():
    while True:
        if os.path.exists(log_path):
            m = re.search(r"VM service is listening on (http://\S+)", open(log_path, errors="replace").read())
            if m: return m.group(1)
        time.sleep(0.3)
uri = wait_for_uri()
ws = websocket.create_connection(uri.replace("http://", "ws://").rstrip("/") + "/ws", timeout=120)
_id = 0
def call(method, **params):
    global _id
    _id += 1
    ws.send(json.dumps({"jsonrpc": "2.0", "id": str(_id), "method": method, "params": params}))
    while True:
        r = json.loads(ws.recv())
        if r.get("id") == str(_id):
            if "error" in r: raise RuntimeError(r["error"])
            return r["result"]
vm = call("getVM")
iso = [i for i in vm["isolates"] if i.get("name", "").startswith("main")] or vm["isolates"]
iso_id = iso[0]["id"]
call("setFlag", name="profile_period", value="500")
call("setFlag", name="profiler", value="true")
def fname(fns, i):
    f = fns[i]["function"]; n = f.get("name", "?")
    owner = f.get("owner") or {}
    on = owner.get("name") if isinstance(owner, dict) else None
    loc = f.get("location") or {}; sc = loc.get("script") or {}
    lib = (sc.get("uri") or "").replace("package:otzaria/", "").replace("package:", "")
    return f"{on + '.' if on else ''}{n}  [{lib}]"
def report(name, t0, t1):
    s = call("getCpuSamples", isolateId=iso_id, timeOriginMicros=t0, timeExtentMicros=t1 - t0)
    fns = s["functions"]
    self_c = collections.Counter(); incl_c = collections.Counter(); total = 0; probe = 0
    for smp in s["samples"]:
        st = smp.get("stack", [])
        if not st: continue
        total += 1
        names = [fname(fns, i) for i in st]
        if any("action_probe.dart" in n for n in names):
            probe += 1; continue
        self_c[names[0]] += 1
        for n in set(names): incl_c[n] += 1
    app = total - probe
    with open(os.path.join(out_dir, re.sub(r"[^\w.-]+", "_", name) + ".txt"), "w") as o:
        o.write(f"{name}: {total} samples ({probe} probe sampler, {app} app) over {(t1-t0)/1000:.0f} ms, period 500us\n\n## inclusive (app frames, % of app samples)\n")
        for n, c in incl_c.most_common(250):
            o.write(f"{c:6d} {100*c/max(app,1):5.1f}%  {n}\n")
        o.write("\n## self\n")
        for n, c in self_c.most_common(60):
            o.write(f"{c:6d} {100*c/max(app,1):5.1f}%  {n}\n")
mark = re.compile(r"\[PROF\] (.+) t0=(\d+)")
pos = 0; pending = []; seen = collections.Counter()
while True:
    with open(log_path, errors="replace") as f:
        f.seek(pos); chunk = f.read(); pos = f.tell()
    for line in chunk.splitlines():
        m = mark.search(line)
        if m:
            seen[m.group(1)] += 1
            pending.append((f"{m.group(1)}.{seen[m.group(1)]}", int(m.group(2))))
        if "[action-probe]" in line and line.rstrip().endswith(" done"):
            pass
    now = call("getVMTimelineMicros")["timestamp"]
    for p in list(pending):
        if now > p[1] + 3000000:
            report(p[0], p[1], p[1] + 2500000); pending.remove(p)
    time.sleep(0.2)
