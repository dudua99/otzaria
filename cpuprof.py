import json, re, sys, time, urllib.request, collections
log, action, out = sys.argv[1], sys.argv[2], sys.argv[3]
def wait_for(pat, timeout=1200):
    t = time.time()
    while time.time() - t < timeout:
        try:
            s = open(log, errors='replace').read()
        except FileNotFoundError:
            s = ''
        m = re.search(pat, s)
        if m: return m
        time.sleep(0.2)
    raise SystemExit('timeout ' + pat)
m = wait_for(r'listening on (http://127\.0\.0\.1:\d+/[^/\s]+=/)')
base = m.group(1)
def rpc(method, **params):
    q = '&'.join(f'{k}={v}' for k, v in params.items())
    with urllib.request.urlopen(f'{base}{method}?{q}', timeout=120) as r:
        j = json.load(r)
    if 'result' not in j: print(method, json.dumps(j)[:500]); raise SystemExit(1)
    return j['result']
print(rpc('setFlag', name='profiler', value='true'))
vm = rpc('getVM')
iso = [i for i in vm['isolates'] if 'main' in i['name']] or vm['isolates']
iid = iso[0]['id']
results = collections.OrderedDict()
n = 0
while True:
    try:
        wait_for(re.escape(action) + r': act', 60)
    except SystemExit:
        break
    t0 = rpc('getVMTimelineMicros')['timestamp']
    wait_for(re.escape(action) + r' (cold|warm)#%d ' % n, 300)
    t1 = rpc('getVMTimelineMicros')['timestamp']
    prof = rpc('getCpuSamples', isolateId=iid, timeOriginMicros=t0, timeExtentMicros=t1 - t0)
    funcs = prof['functions']
    def name(i):
        f = funcs[i]['function']
        o = f.get('owner', {})
        on = o.get('name', '') if isinstance(o, dict) else ''
        u = (f.get('location') or {}).get('script', {}).get('uri', '') if isinstance(f.get('location'), dict) else ''
        return f"{on}.{f.get('name')} [{u.split('/')[-1]}]"
    excl = collections.Counter(); incl = collections.Counter(); chains = collections.Counter()
    pat = re.compile(sys.argv[4]) if len(sys.argv) > 4 else None
    for s in prof['samples']:
        st = s.get('stack', [])
        if not st: continue
        if pat:
            names = [name(i) for i in st]
            if any(pat.search(x) for x in names):
                chains[' < '.join(x.split(' [')[0] for x in names[:14])] += 1
        excl[name(st[0])] += 1
        for i in set(st): incl[name(i)] += 1
    with open(out, 'a') as f:
        f.write(f'== sample {n}: {len(prof["samples"])} samples, period {prof.get("samplePeriod")}us\n-- exclusive\n')
        for k, v in excl.most_common(40): f.write(f'{v}\t{k}\n')
        f.write('-- chains\n')
        for k, v in chains.most_common(25): f.write(f'{v}\t{k}\n')
        f.write('-- inclusive\n')
        for k, v in incl.most_common(400): f.write(f'{v}\t{k}\n')
    n += 1
    # wait for the next act marker beyond this point
    s = open(log, errors='replace').read()
    log_pos = len(s)
    def wait_next():
        t = time.time()
        while time.time() - t < 120:
            s2 = open(log, errors='replace').read()[log_pos:]
            if re.search(re.escape(action) + r': act', s2): return True
            time.sleep(0.2)
        return False
    if not wait_next(): break
    # move log pointer: emulate by trimming log check (simple approach: re-read with offset)
    globals()['_off'] = log_pos
    def wait_for(pat, timeout=1200, _o=log_pos):
        t = time.time()
        while time.time() - t < timeout:
            s = open(log, errors='replace').read()[_o:]
            m = re.search(pat, s)
            if m: return m
            time.sleep(0.2)
        raise SystemExit('timeout ' + pat)
