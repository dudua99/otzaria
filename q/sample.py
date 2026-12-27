import pickle,re,sys,random,io,contextlib
sys.path.insert(0,'/tmp/w/h')
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
fin=pickle.load(open('/tmp/w/q/kfin.pkl','rb'))
excl={int(m[1]) for m in re.finditer(r'^#\d+ \w+ (\d+) ',open('/tmp/w/sample200.txt').read(),re.M)}
for line in open('/tmp/w/h/RANGE-HEADERS.tsv').readlines()[1:]:
    for t in line.rstrip('\n').split('\t')[3].split(','):
        if t.strip(): excl.add(int(t))
units=[(x,l) for x in fin for l in x[5] if l not in excl]
rnd=random.Random(20261227)
S=rnd.sample(units,200)
print('excluded',len(excl),'pool',len(units),'books',len({x[2] for x,_ in S}),file=sys.stderr)
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
cl=lambda s:re.sub(r'\s+',' ',re.sub(r'[\u0591-\u05C7]','',s)).strip()
def vt(bt,ch,v,n=110):
    _,li=lid(bt,[ch,v]); return cl(text(li))[:n] if li else '?'
out=open('/tmp/w/q/mysample.txt','w')
for i,(x,l) in enumerate(S):
    dep,base,dt,bt,dl=x[:5]; t,ch,a,b=rng(base)
    hv=sorted({v for h in homes.get(dep,()) for (ht,hc,ha,hb) in [rng(h)] if ht==t and hc==ch for v in range(ha,hb+1)})
    out.write(f'#{i} {l} {dep} -> {base} homes {hv}\n  C: {cl(text(dl))[:330]}\n  H: {vt(bt,ch,hv[0]) if hv else "-"}\n  D: {vt(bt,ch,a)}\n')
