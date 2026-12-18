import json,sys,collections
from buckets import *
D=json.load(open('data.json'))
for tr in sys.argv[1:]:
    out,gem=run(D[tr]); c=collections.Counter(); ok=collections.Counter(); near=collections.Counter(); unl=collections.Counter()
    for o in out:
        b,riv=best(o); k=bucket(b,riv)
        if not k: continue
        if not o['linked']: unl[k]+=1; continue
        c[k]+=1; L=set(o['linked']); ok[k]+=b['g'] in L
        near[k]+=any(abs(gem[b['g']]['r'][2]-gem[x]['r'][2])<=1 for x in L if x in gem)
    print(f'{tr:10s}', '  '.join(f'{k}:{c[k]}/{ok[k]/max(1,c[k]):.3f}(±1 {near[k]/max(1,c[k]):.2f}) unl={unl[k]}' for k in ['A','A2','B','C','D']))
