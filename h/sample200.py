import sys,pickle,re,random
sys.argv=['x','1']
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules.py').read())
fin=pickle.load(open('/tmp/w/h/final.pkl','rb'))
units=[(x,l) for x in fin for l in x[5]]
rnd=random.Random(81662)
S=[('R',u) for u in rnd.sample(units,170)]
ga=[u for u in units if u[0][2].startswith('Gur Aryeh') and u not in [s[1] for s in S]]
S+=[('GUR',u) for u in rnd.sample(ga,30)]
def vt(bt,ch,v): 
    _,li=lid(bt,[ch,v]); return re.sub(r'\s+',' ',clean(text(li)))[:70] if li else '?'
for i,(k,(x,l)) in enumerate(S):
    dep,base,dt,bt,dl,_,_=x; t,ch,a,b=rng(base)
    hv=sorted(homeset(dep,bt,ch))
    print(f'#{i} {k} {l} {dep} -> {base} homes {hv}')
    print('  C:',re.sub(r'\s+',' ',clean(text(dl)))[:260])
    print('  H:',vt(bt,ch,hv[0]) if hv else '-','|| D:',vt(bt,ch,a))
