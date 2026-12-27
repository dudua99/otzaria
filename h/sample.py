import pickle,random,re,sqlite3,sys
sys.path.insert(0,'/tmp/w/h')
from txt import text,c
from mapdb import lid, heb  # noqa (re-runs mapping quickly)
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=[x for x in pickle.load(open('/tmp/w/h/found.pkl','rb')) if x[5]]
units=[(x,l) for x in f for l in x[5]]
rnd=random.Random(2712)
S=[('R',u) for u in rnd.sample(units,100)]
ram=[u for u in units if u[0][2].startswith('Ramban on')]; S+=[('RAMBAN',u) for u in rnd.sample(ram,30)]
ra=[u for u in units if u[0][2].startswith('Rashi on')]; S+=[('RASHI',u) for u in rnd.sample(ra,30)]
ga=[u for u in units if u[0][2].startswith('Gur Aryeh')]; S+=[('GUR',u) for u in rnd.sample(ga,20)]
def nn(s): return re.sub(r'[\u0591-\u05C7]','',s)
def vt(title,ref):
    t,a=ref.rsplit(' ',1); m=re.match(r'(\d+):(\d+)(?:-(\d+))?',a); ch,f0=int(m[1]),int(m[2]); l=int(m[3] or f0)
    out=[]
    for v in range(f0,min(l,f0+2)+1):
        _,li=lid(title,[ch,v]); out.append(f'[{v}] '+nn(text(li))[:160] if li else '?')
    return ' | '.join(out)
for i,(k,(x,l)) in enumerate(S):
    dep,base,dt,bt,dl,_,_=x
    print(f'### {i} {k} link {l}: {dep}  DEMOTED->{base}  homes={sorted(homes[dep])}')
    print('  C:',nn(text(dl))[:450].replace('\n',' '))
    print('  HOME:',' || '.join(vt(bt,h) for h in sorted(homes[dep]))[:330])
    print('  DEM :',vt(bt,base)[:330])
