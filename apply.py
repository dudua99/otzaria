import json,sys,re
F=sys.argv[1]
o=json.load(open('/tmp/olib/work/occ.json'))
FIXGEM={(7,'סו'),(7,'סה'),(37,'שעי'),(304,"י'")}
def decide(x):
    if x['head']:
        assert re.match(r"^[א-ת]+[.:]</h3>$",x['next']),x
        return 'keep','heading'
    if x['pre'] in ('גי','דמג','דבמג'): return 'keep','real word ('+x['pre']+'דף)'
    if x['letters']=='' and x['next'].startswith('('): return 'keep','page ref'
    if x['line']==11: return 'doubt','כדפס? resulting word not found anywhere'
    if x['gem'] is not None:
        if x['pre'].startswith('('): return 'keep','page ref'
        if x['jf']==0 and (x['line'],x['letters']) not in FIXGEM: return 'keep','page ref'
    return 'fix',''
lines=open(F,encoding='utf8').read().split('\n')
n0=len(lines)
rows=[]
byline={}
for x in o:
    d,why=decide(x); x['d']=d; x['why']=why
    byline.setdefault(x['line'],[]).append(x)
for ln,xs in byline.items():
    l=lines[ln-1]
    for x in sorted(xs,key=lambda x:-x['start']):
        if x['d']!='fix': continue
        s=x['start']+len(x['pre'])
        assert l[s:s+3]=='דף ',(ln,l[s:s+5])
        l=l[:s]+'דפ'+l[s+3:]
    lines[ln-1]=l
open(F,'w',encoding='utf8').write('\n'.join(lines))
assert len(lines)==n0
json.dump(o,open('/tmp/olib/work/decided.json','w',encoding='utf8'),ensure_ascii=False)
import collections; print(collections.Counter((x['d'],x['why']) for x in o))
