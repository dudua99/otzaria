#!/bin/bash
# suite.sh <worktree> <tag>: related tests, one core, machine-readable
export PATH=/opt/flutter/bin:$PATH
cd $1 && taskset -c 3 flutter test -j 1 --reporter json $(cat /root/w/related.txt) > /root/w/suite-$2.json 2>/root/w/suite-$2.err
python3 - "$2" <<'PY'
import json,sys
t=sys.argv[1]; names={}; res={}
for l in open(f'/root/w/suite-{t}.json'):
    try: e=json.loads(l)
    except: continue
    if e.get('type')=='testStart': names[e['test']['id']]=e['test']['name']
    if e.get('type')=='testDone' and not e.get('hidden'):
        res[e['testID']]='skip' if e.get('skipped') else e['result']
c={}
for v in res.values(): c[v]=c.get(v,0)+1
print(t,c)
open(f'/root/w/suite-{t}.fails','w').write('\n'.join(sorted(names[k] for k,v in res.items() if v not in('success','skip'))))
PY
