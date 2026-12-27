import sys,pickle,re
sys.argv=['x','1']
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules.py').read())
for r,x in kept:
    if r in ('header',): continue
    dep,base=x[0],x[1]; _,ch,a,b=rng(base)
    print(r,dep,'->',base,'homes',sorted(homes[dep]),'|',clean(text(x[4]))[:110].replace('\n',' '),'| DEM',' '.join(vwords(x[3],ch,a))[:70])
