import pickle,re,sys,collections
sys.path.insert(0,'/tmp/w/h')
import io,contextlib
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import text
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=[x for x in pickle.load(open('/tmp/w/h/found.pkl','rb')) if x[5]]
HEB={c:v for c,v in zip('אבגדהוזחטיכלמנסעפצקרשת',[1,2,3,4,5,6,7,8,9,10,20,30,40,50,60,70,80,90,100,200,300,400])}
def hn(s):
    s=re.sub('[\'"״׳]','',s); 
    if not s or any(ch not in HEB for ch in s): return None
    return sum(HEB[ch] for ch in s)
def nn(s): return re.sub(r'[\u0591-\u05C7]','',s).replace('&nbsp;',' ')
RH=re.compile(r'^\s*[\[(]\s*([א-ת"\'״׳]{1,5})\s*[-–־]\s*([א-ת"\'״׳]{1,5})\s*[\])]')
def rng(b):
    m=re.match(r'.* (\d+):(\d+)(?:-(\d+))?$',b); return int(m[1]),int(m[2]),int(m[3] or m[2])
hdr=[];dh=[]
def words(s): return re.findall(r'[א-ת]+',s)
for x in f:
    dep,base,dt,bt,dl,links,_=x
    t=nn(text(dl)); ch,a,b=rng(base)
    m=RH.match(t)
    if m:
        p,q=hn(m[1]),hn(m[2])
        if p and q and p<=q and not (b<p or a>q): hdr.append((x,m[0]))
        continue
    # DH = text before first '.' or ' - ' if short
    d=re.split(r'[.:–]| - ',t,1)[0]
    w=words(d)
    if not(2<=len(w)<=6): continue
    def vtxt(v):
        _,li=lid(bt,[ch,v]); return ' '.join(words(nn(text(li)).replace('־',' '))) if li else ''
    home=' '.join(vtxt(rng(h)[1]) for h in homes[dep] if rng(h)[0]==ch) if homes[dep] else ''
    dem=' '.join(vtxt(v) for v in range(a,b+1))
    k=' '.join(w)
    if k in dem and k not in home: dh.append((x,k))
print('range-header comments covering the demoted verse:',len(hdr),'links',sum(len(x[5]) for x,_ in hdr))
for x,h in hdr: print('  ',h,x[0],'->',x[1],'homes',sorted(homes[x[0]]))
print('DH (2-6 words) found in demoted verse but not in home verse:',len(dh))
for x,k in dh: print('  ',x[0],'->',x[1],'homes',sorted(homes[x[0]]),'DH:',k)
pickle.dump((hdr,dh),open('/tmp/w/h/sys.pkl','wb'))
