#!/usr/bin/env python3
"""VM service: heap after a forced GC + retained size of the startup loads.
usage: mem.py <vm-service-http-uri> <out.json>"""
import json, sys, websocket
uri, out = sys.argv[1], sys.argv[2]
ws = websocket.create_connection(uri.replace('http://', 'ws://').rstrip('/') + '/ws', timeout=300)
n = [0]
def call(method, **params):
    n[0] += 1
    ws.send(json.dumps({'jsonrpc': '2.0', 'id': str(n[0]), 'method': method, 'params': params}))
    while True:
        m = json.loads(ws.recv())
        if m.get('id') == str(n[0]):
            if 'error' in m: return {'error': m['error']}
            return m['result']
vm = call('getVM')
iso = [i for i in vm['isolates'] if i['name'] == 'main'][0]['id']
res = {}
def rs(oid):
    r = call('getRetainedSize', isolateId=iso, targetId=oid)
    return r.get('valueAsString') if 'valueAsString' in r else r
prof = call('getAllocationProfile', isolateId=iso, gc=True)
res['heap'] = prof.get('memoryUsage')
members = prof.get('members', [])
def sz(m): return m.get('bytesCurrent', 0)
res['classes'] = {m['class']['name']: [sz(m), m.get('instancesCurrent', 0)] for m in members if sz(m) > 200000}
json.dump(res, open(out, 'w'), indent=1)
print(json.dumps(res)[:500])
