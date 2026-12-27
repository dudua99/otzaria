import json, re, sys, time, urllib.request, collections
log, out = sys.argv[1], sys.argv[2]
def read():
    try: return open(log, errors='replace').read()
    except FileNotFoundError: return ''
def wait_for(pat, start=0, timeout=900):
    t = time.time()
    while time.time() - t < timeout:
        s = read(); m = re.compile(pat).search(s, start)
        if m: return m
        if 'PANPROBE_DONE' in s[start:] or 'PANPROBE_ERROR' in s: return None
        time.sleep(0.05)
    return None
m = wait_for(r'listening on (http://127\.0\.0\.1:\d+/[^/\s]+=/)')
base = m.group(1)
def rpc(method, **params):
    q = '&'.join(f'{k}={v}' for k, v in params.items())
    with urllib.request.urlopen(f'{base}{method}?{q}', timeout=120) as r:
        j = json.load(r)
    return j['result']
iid=None
for _ in range(100):
    try:
        rpc('setFlag', name='profiler', value='true')
        rpc('setFlag', name='profile_period', value='500')
        iid = [i for i in rpc('getVM')['isolates'] if 'main' in i['name']][0]['id']
        break
    except Exception as e:
        time.sleep(0.3)
if iid is None: raise SystemExit('no isolate')
pos = 0
f = open(out, 'w')
while True:
    m = wait_for(r'PANSTART (\S+)', pos)
    if not m: break
    label = m.group(1); pos = m.end()
    t0 = rpc('getVMTimelineMicros')['timestamp']
    m2 = wait_for(r'PANPROBE (\{.*\})', pos)
    if not m2: break
    pos = m2.end()
    t1 = rpc('getVMTimelineMicros')['timestamp']
    prof = rpc('getCpuSamples', isolateId=iid, timeOriginMicros=t0, timeExtentMicros=t1 - t0)
    funcs = prof['functions']
    def name(i):
        fn = funcs[i]['function']
        o = fn.get('owner', {}); on = o.get('name', '') if isinstance(o, dict) else ''
        loc = fn.get('location'); u = loc.get('script', {}).get('uri', '') if isinstance(loc, dict) else ''
        return f"{on}.{fn.get('name')} [{u.split('/')[-1]}]"
    excl = collections.Counter(); incl = collections.Counter(); chains = collections.Counter()
    skip = re.compile(r'zone.dart|future_impl|schedule_microtask|isolate_patch|timer_impl|timer_patch')
    for s in prof['samples']:
        st = s.get('stack', [])
        if not st: continue
        names = [name(i) for i in st]
        chains[' < '.join(x.split(' [')[0] for x in names if not skip.search(x))[:600]] += 1
        excl[name(st[0])] += 1
        for i in set(st): incl[name(i)] += 1
    f.write(f'== {label}: {len(prof["samples"])} samples, period {prof.get("samplePeriod")}us, {m2.group(1)[:200]}\n-- inclusive (app/pdfrx/framework top)\n')
    for k, v in incl.most_common(80): f.write(f'{v}\t{k}\n')
    f.write('-- chains\n')
    for k, v in chains.most_common(25): f.write(f'{v}\t{k}\n')
    f.write('-- exclusive\n')
    for k, v in excl.most_common(30): f.write(f'{v}\t{k}\n')
    f.flush()
