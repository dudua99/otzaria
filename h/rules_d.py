# lib8166c: keep-rules on top of the lib8166 gate. Input found.pkl (demoted rows mapped to v44).
import pickle,re,sys,collections,csv
sys.path.insert(0,'/tmp/w/h')
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=[x for x in pickle.load(open('/tmp/w/h/found.pkl','rb')) if x[5]]
HEB={c:v for c,v in zip('אבגדהוזחטיכלמנסעפצקרשת',[1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400])}
FIN=str.maketrans('ךםןףץ','כמנפצ')
def hn(s):
    s=re.sub('[\'"״׳]','',s)
    if not s or any(ch not in HEB for ch in s): return None
    return sum(HEB[ch] for ch in s)
def clean(s):
    s=s.replace('&nbsp;',' ').replace('\u05be',' ')
    s=re.sub(r'<[^>]+>',' ',s)
    s=re.sub(r'[\u0591-\u05C7]','',s)
    return s
def words(s): return [w.translate(FIN) for w in re.findall(r'[א-ת]+',s)]
RH=re.compile(r'[\[(]\s*([א-ת"\'״׳]{1,5})\s*[-–־]\s*([א-ת"\'״׳]{1,5})\s*[\])]')
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
vcache={}
def vwords(bt,ch,v):
    k=(bt,ch,v)
    if k not in vcache:
        _,li=lid(bt,[ch,v]); vcache[k]=words(re.sub(r'^\s*\([^)]{1,6}\)','',clean(text(li)))) if li else []
    return vcache[k]
def contains(seq,sub):
    n=len(sub); return n>0 and any(seq[i:i+n]==sub for i in range(len(seq)-n+1))
LEAD={w.translate(FIN) for w in ('וטעם','טעם','ד','ה','דה','פי','פירוש')}
def dh(t):
    t=clean(t).strip()
    t=re.sub(r'^\s*[\[(][^\])]{1,12}[\])]\s*','',t)   # leading (verse) mark
    d=re.split(r'[.:–]| - |,',t,maxsplit=1)[0]
    w=words(d)
    while w and w[0] in LEAD: w=w[1:]
    return w if 1<=len(w)<=6 else None
def homeset(dep,bt,ch):
    out=set()
    for h in homes[dep]:
        t,c,a,b=rng(h)
        if t==bt and c==ch: out.update(range(a,b+1))
    return out
hdr={}
EX=[x for x in (sys.argv[2].split(',') if len(sys.argv)>2 and sys.argv[2] else [])]
EXEMPT=lambda dt: any(dt==e or dt.startswith(e+' on ') for e in EX)
why=collections.Counter(); kept=[]; demo=[]
MINDH=int(sys.argv[1]) if len(sys.argv)>1 else 1
for x in f:
    dep,base,dt,bt,dl,links,_=x
    _,ch,a,b=rng(base)
    hv=homeset(dep,bt,ch)
    t=text(dl); r=None
    for m in RH.finditer(clean(t)):
        p,q=hn(m[1]),hn(m[2])
        if p and q and p<=q and not(b<p or a>q): r='header'; hdr[(dep,base)]=(p,q); break
    if not r and EXEMPT(dt): r='exempt'
    if not r and hv and any(min(hv)<v<max(hv) for v in range(a,b+1)): r='between'
    if not r:
        w=dh(t)
        dem=[vwords(bt,ch,v) for v in range(a,b+1)]
        hw=[vwords(bt,ch,v) for v in hv]
        if w and len(w)>=MINDH and any(contains(s,w) for s in dem) and not any(contains(s,w) for s in hw): r='dh'
        if not r:
            ow=words(clean(re.sub(r'^\s*[\[(][^\])]{1,12}[\])]\s*','',clean(t))))
            while ow and ow[0] in LEAD: ow=ow[1:]
            for k in range(min(6,len(ow)),1,-1):
                p=ow[:k]
                if any(contains(s,p) for s in dem):
                    if not any(contains(s,p) for s in hw): r='dhprefix'
                    break
    if not r and len(hv)>=2:
        # contiguous run of >=2 home verses touching the demoted verse
        s=sorted(hv)
        runs=[];cur=[s[0]]
        for v in s[1:]:
            if v==cur[-1]+1: cur.append(v)
            else: runs.append(cur); cur=[v]
        runs.append(cur)
        if any(len(R)>=2 and (a==R[-1]+1 or b==R[0]-1) for R in runs): r='adjacent'
    if r: why[r]+=len(links); kept.append((r,x))
    else: demo.append(x)
print('rules kept links',dict(why),'total kept',sum(why.values()))
print('still demoted links',sum(len(x[5]) for x in demo),'rows',len(demo),'books',len({x[2] for x in demo}))
pickle.dump((kept,demo),open('/tmp/w/h/rules_d.pkl','wb'))
rh=list(csv.DictReader(open('/tmp/w/h/RANGE-HEADERS.tsv'),delimiter='\t'))
keptpairs={(x[0],x[1]) for _,x in kept}
miss=[r for r in rh if (r['comment'],r['demoted_base']) not in keptpairs]
print('RANGE-HEADERS rows',len(rh),'not kept',len(miss),[ (r['comment'],r['demoted_base']) for r in miss][:10])
for dep,base in [("Ramban on Exodus 9:18:2","Exodus 9:20"),("Sforno on Genesis 1:7:1","Genesis 1:8"),("Ibn Ezra on Leviticus 4:28:2","Leviticus 4:26"),("Ramban on Genesis 7:8:1","Genesis 7:9")]:
    print(dep,base,[r for r,x in kept if (x[0],x[1])==(dep,base)])
print('issue example still demoted:',[x[1] for x in demo if x[0]=='Ibn Ezra on Exodus 16:31:1'])
