import sys,glob,collections
run=sys.argv[1]
app=[l.rstrip('\n').split('\t') for f in glob.glob(run+'/ledger/app-*.tsv') for l in open(f)]
t0=min(int(r[0]) for r in app if r[1]=='MAIN'); tr=min(int(r[0]) for r in app if r[1]=='REVEAL')
k=collections.Counter(r[1] for r in app); print(dict(k))
def show(kind,n=40,key=lambda r:(r[3],r[4][:150])):
    c=collections.Counter(); us=collections.Counter(); first={}
    for r in app:
        if r[1]!=kind: continue
        kk=key(r); c[kk]+=1; us[kk]+=int(r[2]); first.setdefault(kk,(int(r[0])-t0)//1000)
    print(f'\n== {kind} ({sum(c.values())})')
    for kk,n_ in sorted(c.items(),key=lambda x:-us[x[0]]-x[1])[:n]:
        print(f'n={n_:4d} {us[kk]/1000:8.1f}ms first={first[kk]:6d}ms  {kk[0][:110]} || {kk[1][:160]}')
show('periodic'); show('tick',30,key=lambda r:(r[3].split('#')[0],r[4][:150])); show('http'); show('dbw',40,key=lambda r:(r[3].split('(')[0],r[4][:160]))
show('blocEvent',30,key=lambda r:(r[3],''))
show('timer',30)
