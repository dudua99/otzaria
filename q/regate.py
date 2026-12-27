# QA: final demoted set from the REAL Kotlin results (kotlin-out.tsv), then my own sample.
import pickle,re,sys,random,collections,io,contextlib
sys.path.insert(0,'/tmp/w/h')
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text,c
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=[x for x in pickle.load(open('/tmp/w/h/found.pkl','rb')) if x[5]]
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
aug={k:set(v) for k,v in homes.items()}
kept=collections.Counter()
for line in open('/tmp/w/q/kotlin-out.tsv'):
    dep,base,res=line.rstrip('\n').split('\t')
    if res: aug.setdefault(dep,set()).add(res); kept['header' if res!=base else 'base']+=1
def overl(dep,base):
    t,ch,a,b=rng(base)
    for h in aug.get(dep,()):
        try: ht,hc,ha,hb=rng(h)
        except TypeError: continue
        if ht==t and hc==ch and ha<=b and a<=hb: return True
    return False
fin=[x for x in f if not overl(x[0],x[1])]
L={l for x in fin for l in x[5]}
print('kotlin kept rows',dict(kept),'final links',len(L),'lines',len({x[4] for x in fin}),'books',len({x[2] for x in fin}))
pickle.dump(fin,open('/tmp/w/q/kfin.pkl','wb'))
# compare with the author's python final
afin=pickle.load(open('/tmp/w/h/final.pkl','rb'))
AL={l for x in afin for l in x[5]}
print('author final links',len(AL),'only-kotlin',len(L-AL),'only-author',len(AL-L))
for x in fin:
    if set(x[5])-AL: print('  demoted by Kotlin, kept by author sim:',x[0],'->',x[1])
for x in afin:
    if set(x[5])-L: print('  kept by Kotlin, demoted by author sim:',x[0],'->',x[1])
