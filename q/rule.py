import pickle,re,sys,io,contextlib
sys.path.insert(0,'/tmp/w/h'); sys.path.insert(0,'/tmp/w/q')
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
from labels import REAL,DOUBT
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
fin=pickle.load(open('/tmp/w/q/kfin.pkl','rb'))
lines=open('/tmp/w/q/mysample.txt').read().split('\n')
idx={int(m[1]):int(m[2]) for l in lines for m in [re.match(r'#(\d+) (\d+) ',l)] if m}
byl={l:x for x in fin for l in x[5]}
cl=lambda s:re.sub(r'\s+',' ',re.sub(r'[\u0591-\u05C7]','',s.replace('&nbsp;',' ').replace('&thinsp;',' ').replace('\u05be',' '))).strip()
FIN=str.maketrans('ךםןףץ','כמנפצ')
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
def vt(bt,ch,v):
    _,li=lid(bt,[ch,v]); return re.sub(r'^\(\S+\) ','',cl(text(li))) if li else ''
HEB={c:v for c,v in zip('אבגדהוזחטיכלמנסעפצקרשת',[1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400])}
hn=lambda s:sum(HEB.get(ch,0) for ch in re.sub('[\'"״׳]','',s))
res={}
for i in range(200):
    x=byl[idx[i]]; dep,base,dt,bt,dl=x[:5]; t,ch,va,vb=rng(base)
    c=cl(text(dl))
    # A: a range header anywhere "(X-Y)" covering the demoted verse
    A=any(hn(m[1])<=vb and va<=hn(m[2]) for m in re.finditer(r'[\[(]\s*([א-ת]{1,3})\s*[-–־]\s*([א-ת]{1,3})\s*[\])]',c))
    # B: a quote (>=3 words) of the demoted verse, absent from the homes, not followed by "(" within 25 chars
    hv=sorted({v for h in homes.get(dep,()) for (ht,hc,ha,hb) in [rng(h)] if ht==t and hc==ch for v in range(ha,hb+1)})
    toks=[(m.group().translate(FIN),m.end()) for m in re.finditer(r'[א-ת]+',c)]
    cw=[w for w,_ in toks]
    hw=[[w.translate(FIN) for w in re.findall(r'[א-ת]+',vt(bt,ch,v))] for v in hv]
    B=False
    for v in range(va,vb+1):
        d=[w.translate(FIN) for w in re.findall(r'[א-ת]+',vt(bt,ch,v))]
        for s in range(len(d)-2):
            run=d[s:s+3]
            if any(h[k:k+3]==run for h in hw for k in range(len(h)-2)): continue
            for k in range(len(cw)-2):
                if cw[k:k+3]==run:
                    after=c[toks[k+2][1]:toks[k+2][1]+25]
                    if '(' not in after: B=True
    res[i]=(A,B)
for name,f in [('A header anywhere',lambda a,b:a),('B quote w/o citation',lambda a,b:b),('A or B',lambda a,b:a or b)]:
    k=[i for i in res if f(*res[i])]
    print(f'{name}: keeps real {len([i for i in k if i in REAL])}/15, doubt {len([i for i in k if i in DOUBT])}/23, refs {len([i for i in k if i not in REAL|DOUBT])}/162')
print('real not kept by A|B:',[i for i in sorted(REAL) if not any(res[i])])
