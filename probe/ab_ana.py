import json,glob,statistics,collections,sys
def load(d):
    L=int(open(d+'/launch_epoch_ms').read()); p=json.load(open(d+'/probe.json')); tl=json.load(open(d+'/probe.json.timeline.json'))
    rev=p['REVEAL']['epoch_ms']-L; main0=rev-tl['revealMs']; m={x['name']:x['atMs'] for x in tl['marks']}
    T=collections.defaultdict(dict)
    for line in open(d+'/threads.tsv').readlines()[1:]:
        e,tid,name,c=line.rstrip('\n').split('\t'); T[int(e)-L][(tid,name)]=int(c)
    ts=sorted(T)
    def at(t):
        b=ts[0]
        for x in ts:
            if x<=t: b=x
        return T[b]
    A=at(rev);B=at(rev+30000)
    ui=sum(v-A.get(k,0) for k,v in B.items() if k[1]=='otzaria')
    ch=sum(v-A.get(k,0) for k,v in B.items() if k[1]=='children')
    tot=sum(v-A.get(k,0) for k,v in B.items())
    pr=p.get('_runDeferredProtocolRegistration',{})
    return dict(book=main0+m['activeBookLoaded'],reveal=rev,proto_sync=pr.get('sync_us',0)/1000,proto_max=pr.get('max_us',0)/1000,ui30=ui,children30=ch,total30=tot)
for side in ['dev','fix']:
    rs=[load(d) for d in sorted(glob.glob(f'{sys.argv[1]}/{side}/warm-*'))]
    print(side, len(rs))
    for k in rs[0]:
        vals=[r[k] for r in rs]; print('   %-12s median %8.1f  min %8.1f max %8.1f  %s'%(k,statistics.median(vals),min(vals),max(vals),[round(v,1) for v in vals]))
