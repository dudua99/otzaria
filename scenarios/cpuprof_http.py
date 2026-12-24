# usage: python3 cpuprof_http.py <http-vm-url> <seconds-back> -> top functions of the main isolate
import json, sys, urllib.request, urllib.parse, collections, re
base, back = sys.argv[1], float(sys.argv[2])
def call(m, **p):
    q = urllib.parse.urlencode(p)
    with urllib.request.urlopen(base + m + ('?' + q if q else ''), timeout=120) as r:
        d = json.load(r)
    return d.get('result', d)
vm = call('getVM')
iso = next((i for i in vm['isolates'] if i['name'] == 'main'), vm['isolates'][0])
now = call('getVMTimelineMicros')['timestamp']
s = call('getCpuSamples', isolateId=iso['id'], timeOriginMicros=int(now - back*1e6), timeExtentMicros=int(back*1e6))
fns = s['functions']; per = s['samplePeriod']/1000
def name(k):
    f = fns[k]['function']; o = f.get('owner') or {}
    uri = ((f.get('location') or {}).get('script') or {}).get('uri', '')
    return f"{o.get('name','')+'.' if o.get('name') else ''}{f.get('name')}  {re.sub(r'.*/lib/', '', uri)}"
excl = collections.Counter(); incl = collections.Counter()
for smp in s['samples']:
    st = smp.get('stack') or []
    if not st: continue
    excl[st[0]] += 1
    for k in set(st): incl[k] += 1
print(f"samples={s['sampleCount']} period={per}ms window={back}s")
print('--- inclusive, package:otzaria')
n=0
for k, v in incl.most_common():
    uri = ((fns[k]['function'].get('location') or {}).get('script') or {}).get('uri', '')
    if 'package:otzaria/' in uri:
        print(f"{v*per:8.0f}ms {name(k)}"); n+=1
        if n>=50: break
print('--- exclusive')
for k, v in excl.most_common(30): print(f"{v*per:8.0f}ms {name(k)}")
