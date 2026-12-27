import json, re, sys, time, urllib.request, subprocess, os
log, out = sys.argv[1], sys.argv[2]
ack = out + '.ack'
def read():
    try: return open(log, errors='replace').read()
    except FileNotFoundError: return ''
def wait(pat, start=0, timeout=900):
    t = time.time()
    while time.time() - t < timeout:
        s = read(); m = re.compile(pat).search(s, start)
        if m: return m
        if 'HTDONE' in s[start:] or 'HTERROR' in s: return None
        time.sleep(0.05)
m = wait(r'listening on (http://127\.0\.0\.1:\d+/[^/\s]+=/)')
base = m.group(1)
def rpc(method, **params):
    q = '&'.join(f'{k}={v}' for k, v in params.items())
    with urllib.request.urlopen(f'{base}{method}?{q}', timeout=300) as r:
        return json.load(r)['result']
pid = int(wait(r'HTPID (\d+)').group(1))
iid = None
for _ in range(200):
    try:
        iid = [i for i in rpc('getVM')['isolates'] if 'main' in i['name']][0]['id']; break
    except Exception: time.sleep(0.3)
pos = 0
res = open(out, 'w')
while True:
    m = re.compile(r'HTMARK (\S+)|HTMINIMIZE|HTDONE').search(read(), pos)
    if not m:
        if 'HTERROR' in read() or 'exit ' in read()[pos:]: break
        time.sleep(0.05); continue
    pos = m.end()
    if m.group(0) == 'HTDONE': break
    if m.group(0) == 'HTMINIMIZE':
        env = dict(os.environ)
        wid = subprocess.run(['xdotool', 'search', '--pid', str(pid)], capture_output=True, text=True, env=env).stdout.split()
        for w in wid: subprocess.run(['xdotool', 'windowminimize', w], env=env)
        res.write(json.dumps({'minimized': wid}) + '\n'); continue
    name = m.group(1)
    prof = rpc('getAllocationProfile', isolateId=iid, gc='true')
    mem = prof.get('memoryUsage', {})
    rss = 0
    for line in open(f'/proc/{pid}/status'):
        if line.startswith('VmRSS'): rss = int(line.split()[1])
    top = sorted(prof['members'], key=lambda x: -x.get('bytesCurrent', 0))[:25]
    res.write(json.dumps({'mark': name, 'heapUsed': mem.get('heapUsage'), 'external': mem.get('externalUsage'), 'rssKb': rss,
        'top': [(x['class']['name'], x.get('bytesCurrent', 0), x.get('instancesCurrent', 0)) for x in top]}, ensure_ascii=False) + '\n')
    res.flush()
    open(ack, 'w').write(name)
