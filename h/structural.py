import pickle,re,collections,glob,csv,json
homes,blanks=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
dem=pickle.load(open('/tmp/w/h/demoted.pkl','rb'))
hdr,dh=pickle.load(open('/tmp/w/h/sys.pkl','rb'))
H={(x[0],x[1]) for x,_ in hdr}
# verses on which each commentary has its own comments: from all refs seen in links (dep side) - approximation
own=collections.defaultdict(set)
for d,hs in homes.items():
    t,a=d.rsplit(' ',1); p=a.split(':')
    if len(p)>=2: own[t].add((int(p[0]),int(p[1])))
for dep,base,dt,bt in blanks:
    t,a=dep.rsplit(' ',1); p=a.split(':')
    if len(p)>=2 and p[0].isdigit() and p[1].isdigit(): own[t].add((int(p[0]),int(p[1])))
def rng(b):
    m=re.match(r'.* (\d+):(\d+)(?:-(\d+))?$',b); return int(m[1]),int(m[2]),int(m[3] or m[2])
sel=[];
for dep,base,dt,bt in dem:
    t=dep.rsplit(' ',1)[0]; ch,a,b=rng(base)
    hs=[rng(h) for h in homes[dep]]
    hl=max(h[2] for h in hs if h[0]==ch)
    contiguous = a==hl+1
    noown = all((ch,v) not in own[t] for v in range(a,b+1))
    if contiguous and noown: sel.append((dep,base))
S=set(sel)
print('structural (next verse(s), commentary has no comment there):',len(S),' header cases caught:',len(H&S),'of',len(H))
print('missed headers:',[h for h in H if h not in S][:10])
import random; random.seed(1)
for x in random.sample(sorted(S-H),min(25,len(S-H))): print('  other:',x)
