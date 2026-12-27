import pickle,re,sys,random,io,contextlib
sys.path.insert(0,'/tmp/w/h')
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
fin=pickle.load(open('/tmp/w/q/kfin.pkl','rb'))
lines=open('/tmp/w/q/mysample.txt').read().split('\n')
idx={int(m[1]):(int(m[2]),m[3]) for l in lines for m in [re.match(r'#(\d+) (\d+) (.*) -> ',l)] if m}
byl={l:x for x in fin for l in x[5]}
cl=lambda s:re.sub(r'\s+',' ',re.sub(r'[\u0591-\u05C7]','',s)).strip()
for a in sys.argv[1:]:
    i=int(a); l,dep=idx[i]; x=byl[l]
    print(f'#{i} {dep} -> {x[1]}\n  {cl(text(x[4]))[:int(1400)]}\n')
