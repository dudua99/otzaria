# QA: export every gate-demoted row with raw texts, for the real Kotlin tanakhTextHome.
import pickle,re,sys,io,contextlib,zstandard
sys.path.insert(0,'/tmp/w/h')
with contextlib.redirect_stdout(io.StringIO()):
    from mapdb import lid
from txt import c,dz
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=[x for x in pickle.load(open('/tmp/w/h/found.pkl','rb')) if x[5]]
def raw(li):
    r=c.execute('select content from line_content where id=?',(li,)).fetchone()
    if not r: return ''
    try: return dz.decompress(r[0],max_output_size=10**7).decode()
    except Exception: return zstandard.ZstdDecompressor().decompress(r[0],max_output_size=10**7).decode()
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
esc=lambda s:s.replace('\\','\\\\').replace('\t','\\t').replace('\n','\\n')
seen=set(); out=open('/tmp/w/q/cases.tsv','w'); n=0
for x in f:
    dep,base,dt,bt,dl=x[:5]
    if (dep,base) in seen: continue
    seen.add((dep,base))
    t,ch,a,b=rng(base)
    hs=sorted(homes.get(dep,()))
    vs=set(range(a,b+1))
    for h in hs:
        try: ht,hc,ha,hb=rng(h)
        except TypeError: continue
        if ht==t and hc==ch: vs|=set(range(ha,hb+1))
    vt=[]
    for v in sorted(vs):
        _,li=lid(bt,[ch,v])
        if li: vt.append(f'{v}={esc(raw(li))}')
    out.write('\t'.join([dep,base,'|'.join(hs),esc(raw(dl))]+vt)+'\n'); n+=1
print('rows',n)
