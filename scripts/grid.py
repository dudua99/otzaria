import json,collections,itertools,pickle
from match3 import *
D=json.load(open('data.json'))
TR=['פסחים','בבא בתרא','בבא מציעא','בבא קמא','גיטין','מגילה','מכות','ראש השנה','תענית','קידושין','סנהדרין','ברכות']
R={}
for tr in TR:
    out,gem=run(D[tr]); rows=[]
    for o in out:
        if not o['linked']: continue
        b,riv=best(o)
        if not b: continue
        rows.append((b['u'],b['ufirst'],len(riv),b['cov'],b['g'] in set(o['linked'])))
    R[tr]=rows
pickle.dump(R,open('rows.pkl','wb'))
res=[]
for U,F,RV,C in itertools.product([4,5,6,8,10,12],[1,2,3,5],[0,1],[0,0.1,0.2,0.3,0.5]):
    per={}
    for tr,rows in R.items():
        s=[r for r in rows if r[0]>=U and r[1]<F and r[2]<=RV and r[3]>=C]
        per[tr]=(len(s),sum(r[4] for r in s))
    n=sum(v[0] for v in per.values()); k=sum(v[1] for v in per.values())
    mn=min((v[1]/v[0] for v in per.values() if v[0]>=10),default=1)
    res.append((k/max(n,1),n,mn,U,F,RV,C,per))
for r in sorted([r for r in res if r[0]>=0.95],key=lambda r:-r[1])[:12]:
    print(f'pooled {r[0]:.3f} n={r[1]} min/tr(n>=10) {r[2]:.3f}  u>={r[3]} first<{r[4]} rival<={r[5]} cov>={r[6]}')
