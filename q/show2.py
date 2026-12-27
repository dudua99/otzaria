import pickle,re,sys,io,contextlib
sys.path.insert(0,'/tmp/w/h')
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
fin=pickle.load(open('/tmp/w/q/kfin.pkl','rb'))
lines=open('/tmp/w/q/mysample.txt').read().split('\n')
idx={int(m[1]):int(m[2]) for l in lines for m in [re.match(r'#(\d+) (\d+) ',l)] if m}
byl={l:x for x in fin for l in x[5]}
cl=lambda s:re.sub(r'\s+',' ',re.sub(r'[\u0591-\u05C7]','',s.replace('&nbsp;',' ').replace('&thinsp;',' ').replace('\u05be',' '))).strip()
FIN=str.maketrans('ךםןףץ','כמנפצ')
W=lambda s:[w.translate(FIN) for w in re.findall(r'[א-ת]+',s)]
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
def vt(bt,ch,v):
    _,li=lid(bt,[ch,v]); return re.sub(r'^\(\S+\) ','',cl(text(li))) if li else ''
a,b=int(sys.argv[1]),int(sys.argv[2]); N=int(sys.argv[3]) if len(sys.argv)>3 else 600
for i in range(a,b):
    x=byl[idx[i]]; dep,base,dt,bt,dl=x[:5]; t,ch,va,vb=rng(base)
    hv=sorted({v for h in homes.get(dep,()) for (ht,hc,ha,hb) in [rng(h)] if ht==t and hc==ch for v in range(ha,hb+1)})
    c=cl(text(dl)); cw=W(c)
    hw=[W(vt(bt,ch,v)) for v in hv]; dw=[W(vt(bt,ch,v)) for v in range(va,vb+1)]
    best=[]
    for d in dw:
        for s in range(len(d)):
            for e in range(s+2,len(d)+1):
                run=d[s:e]
                if e-s<=len(best): continue
                inC=any(cw[k:k+len(run)]==run for k in range(len(cw)-len(run)+1))
                inH=any(any(h[k:k+len(run)]==run for k in range(len(h)-len(run)+1)) for h in hw)
                if inC and not inH: best=run
    print(f'#{i} {dep} -> {base} homes {hv}\n  C: {c[:N]}\n  H: {vt(bt,ch,hv[0])[:90] if hv else "-"}\n  D: {vt(bt,ch,va)[:110]}\n  Q: {" ".join(best)}')
