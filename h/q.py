import sys,pickle,re,collections
sys.argv=['x','1']
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    exec(open('/tmp/w/h/rules.py').read())
fin=pickle.load(open('/tmp/w/h/final.pkl','rb'))
R2=re.compile(r'^\s*\S{0,10}\s*[\[(]\s*([א-ת"\'״׳]{1,5})\s*[-–־]\s*([א-ת"\'״׳]{1,5})\s*[\])]')
c=collections.Counter()
for x in fin:
    t=clean(text(x[4])).strip()
    m=R2.match(t)
    if m:
        _,ch,a,b=rng(x[1]); p,q=hn(m[1]),hn(m[2])
        cov = p and q and p<=q and not(b<p or a>q)
        print('COV' if cov else 'no ', x[0],'->',x[1],'|',t[:60])
