import json,sys,collections
from match import *
D=json.load(open('data.json'))
for tr in sys.argv[1:]:
    t=D[tr]; out,gem=run(t)
    rows=[]
    same=other=0
    for o in out:
        if not o['linked']: continue
        L=set(o['linked'])
        if any(gem.get(x,{}).get('r',(0,0))[:2]==o['r'][:2] for x in L): same+=1
        else: other+=1
        s1,g1=o['scores'][0]; s2=o['scores'][1][0] if len(o['scores'])>1 else 0
        rows.append((s1,s1-s2,g1 in L))
    print(tr,'linked',len(rows),'linked on same amud',same,'not',other)
    for th1,thm in [(0,0),(5,0),(10,0),(10,5),(15,5),(20,10),(30,15)]:
        sel=[r for r in rows if r[0]>=th1 and r[1]>=thm]
        print(f'  s1>={th1} margin>={thm}: n={len(sel)} prec={sum(r[2] for r in sel)/max(1,len(sel)):.3f}')
