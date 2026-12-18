import json,sys
from match2 import *
D=json.load(open('data.json'))
for tr in sys.argv[1:]:
    t=D[tr]; out,gem=run(t); rows=[]
    for o in out:
        if not o['linked']: continue
        p=predict(o,1)
        if not p: rows.append(None); continue
        b=p[0]; L=set(o['linked'])
        # features: n of best, first position, number of other segs with n>=3 starting within 15 tokens
        rival=[s for s in p[1:] if s['first']-b['first']<10]
        rows.append(dict(ok=b['g'] in L,n=b['n'],first=b['first'],cov=b['cov'],rival=len(rival),near=any(abs(gem[b['g']]['r'][2]-gem[x]['r'][2])<=1 for x in L if x in gem)))
    tot=len(rows); rows2=[r for r in rows if r]
    print(tr,'linked',tot,'with any match',len(rows2))
    for name,f in [('all',lambda r:True),('n>=3',lambda r:r['n']>=3),('n>=5',lambda r:r['n']>=5),('n>=5 first<5',lambda r:r['n']>=5 and r['first']<5),('n>=8 first<3',lambda r:r['n']>=8 and r['first']<3),('n>=5 first<5 rival0',lambda r:r['n']>=5 and r['first']<5 and r['rival']==0),('n>=8 first<3 rival0',lambda r:r['n']>=8 and r['first']<3 and r['rival']==0),('cov>=.5 first<3 rival0',lambda r:r['cov']>=.5 and r['first']<3 and r['rival']==0 and r['n']>=3)]:
        s=[r for r in rows2 if f(r)]
        print(f'  {name}: n={len(s)} prec={sum(r["ok"] for r in s)/max(1,len(s)):.3f} near={sum(r["near"] for r in s)/max(1,len(s)):.3f}')
