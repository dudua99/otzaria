import pickle,re,sys,collections,io,contextlib
sys.path.insert(0,'/tmp/w/h')
homes,_=pickle.load(open('/tmp/w/h/rows.pkl','rb'))
f=[x for x in pickle.load(open('/tmp/w/h/found.pkl','rb')) if x[5]]
EX=["Abarbanel","Da'at Zekenim","Ezra ben Solomon","Haamek Davar","Ibn Ezra","Ibn Ezra HaKatzar","Kitzur Ba'al HaTurim","Kli Yakar","Malbim","Nachal Eshkol","Ohr Chadash","Or HaChaim","Radak","Ramban","Rashbam","Rashi","Sforno"]
def essay(dep):
    t=dep.strip().rsplit(' ',1)[0]
    return any(t==e or t.startswith(e+' on ') for e in EX)
def rng(b):
    m=re.match(r'(.*) (\d+):(\d+)(?:-(\d+))?$',b); return m[1],int(m[2]),int(m[3]),int(m[4] or m[3])
aug={k:set(v) for k,v in homes.items()}
kept=collections.Counter()
for line in open('/tmp/w/q/kotlin-out.tsv'):
    dep,base,res=line.rstrip('\n').split('\t')
    if essay(dep): aug.setdefault(dep,set()).add(base); kept['essay']+=1; continue
    if res: aug.setdefault(dep,set()).add(res); kept['header' if res!=base else 'text']+=1
def overl(dep,base):
    t,ch,a,b=rng(base)
    for h in aug.get(dep,()):
        try: ht,hc,ha,hb=rng(h)
        except TypeError: continue
        if ht==t and hc==ch and ha<=b and a<=hb: return True
    return False
fin=[x for x in f if not overl(x[0],x[1])]
L={l for x in fin for l in x[5]}
print('kotlin rows kept',dict(kept),'final links',len(L),'lines',len({x[4] for x in fin}),'books',len({x[2] for x in fin}))
sim=pickle.load(open('/tmp/w/q/final_d_final.pkl','rb')); SL={l for x in sim for l in x[5]}
print('sim final',len(SL),'only-kotlin',len(L-SL),'only-sim',len(SL-L))
for x in fin:
    if set(x[5])-SL: print('  kotlin demotes, sim keeps:',x[0],'->',x[1])
for x in sim:
    if set(x[5])-L: print('  kotlin keeps, sim demotes:',x[0],'->',x[1])
pickle.dump(fin,open('/tmp/w/q/kfin_d.pkl','wb'))
