import pickle,re,sys
sys.path.insert(0,'/tmp/w/h')
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=pickle.load(open('/tmp/w/h/found.pkl','rb'))
def nn(s): return re.sub(r'[\u0591-\u05C7]','',s)
for dep in sys.argv[1:]:
    xs=[x for x in f if x[0]==dep]
    print('##',dep,'homes',sorted(homes.get(dep,())),'demoted',[x[1] for x in xs])
    if xs: print('  C:',nn(text(xs[0][4]))[:700])
    for x in xs:
        bt=x[3]; m=re.match(r'.* (\d+):(\d+)(?:-(\d+))?$',x[1]); ch,a=int(m[1]),int(m[2])
        _,li=lid(bt,[ch,a]); print('  DEM',a,nn(text(li))[:200])
    for h in sorted(homes.get(dep,())):
        m=re.match(r'(.*) (\d+):(\d+)',h); _,li=lid(m[1],[int(m[2]),int(m[3])]); print('  HOME',h,nn(text(li))[:200] if li else '?')
