# Final effect of 8166c: augmented homes (as the Kotlin adds them), then the gate again.
import sys,pickle,re,collections,random
import os
sys.argv=['x','1',os.environ.get('EXEMPT','')]
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules_d.py').read())
aug={k:set(v) for k,v in homes.items()}
for r,x in kept:
    dep,base=x[0],x[1]; t,ch,a,b=rng(base)
    if r=='header':
        p,q=hdr[(dep,base)]; aug[dep].add(f'{t} {ch}:{p}-{q}')
    elif r=='exempt': aug[dep].add(base)
    else: aug[dep].add(base)
def overl(dep,base):
    t,ch,a,b=rng(base)
    for h in aug[dep]:
        ht,hc,ha,hb=rng(h)
        if ht==t and hc==ch and ha<=b and a<=hb: return True
    return False
fin=[x for x in f if not overl(x[0],x[1])]
L={l for x in fin for l in x[5]}
print('final demoted v44 COMMENTARY links',len(L),'comment lines',len({x[4] for x in fin}),'books',len({x[2] for x in fin}),'rows',len(fin))
allL={l for x in f for l in x[5]}
print('kept by reason',dict(why))
print('lib8166 (QA count) links',len(allL),'kept back',len(allL-L))
cnt=collections.Counter()
for x in fin:
    for l in x[5]: cnt[x[2]]+=1
grp=collections.Counter()
for k,v in cnt.items():
    g=re.sub(r' on .*','',k); grp[g]+=v
print('by commentator:'); [print(f'  {g}\t{v}') for g,v in grp.most_common()]
pickle.dump(fin,open('/tmp/w/h/final_d.pkl','wb'))
# lines left w/o COMMENTARY
import sqlite3
from txt import c
left=0
for dl in {x[4] for x in fin}:
    rs={r[0] for r in c.execute('select id from link where connectionTypeId=1 and (sourceLineId=? or targetLineId=?)',(dl,dl))}
    if not rs-L: left+=1
print('comment lines left without COMMENTARY',left)
