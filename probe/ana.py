# usage: ana.py <run dir>... -> per run: key times (ms from launch) + CPU per thread group in windows + top probe rows
import json,sys,collections,os,statistics
def grp(n):
    n=n.lower()
    if n.startswith('llvmpipe'): return 'raster-sw'
    if '.raster' in n: return 'raster'
    if '.ui' in n or n.startswith('otzaria'): return 'ui/main'
    if '.io' in n: return 'io'
    if 'dartworker' in n or 'dart' in n: return 'dart-workers'
    return 'other'
rows=[]
for d in sys.argv[1:]:
    L=int(open(d+'/launch_epoch_ms').read()); p=json.load(open(d+'/probe.json'))
    tl=json.load(open(d+'/probe.json.timeline.json'))
    rev=p['REVEAL']['epoch_ms']-L
    marks={m['name']:m['atMs'] for m in tl['marks']}
    main0=rev-tl['revealMs']   # launch->main
    book=main0+marks.get('activeBookLoaded',-1); ff=main0+marks.get('reveal:firstFrame',-1)
    # threads
    T=collections.defaultdict(dict); names={}
    for line in open(d+'/threads.tsv').readlines()[1:]:
        e,tid,name,c=line.rstrip('\n').split('\t'); T[int(e)-L][tid]=int(c); names[tid]=name
    times=sorted(T)
    def cpu_at(t):
        best=None
        for x in times:
            if x<=t: best=x
        return T[best] if best is not None else {}
    def window(a,b):
        A=cpu_at(a);B=cpu_at(b);g=collections.Counter()
        for tid,c in B.items(): g[grp(names[tid])]+=c-A.get(tid,0)
        return g
    w1=window(0,rev); w2=window(rev,rev+30000)
    rows.append(dict(run=os.path.basename(d),main=main0,book=book,reveal=rev,firstFrame=ff,cpu_pre=dict(w1),cpu_30=dict(w2),
        probe={k:v for k,v in p.items() if 'sync_us' in v}))
for r in rows:
    print(f"{r['run']}: main {r['main']} book {r['book']} reveal {r['reveal']} | cpu<reveal {sum(r['cpu_pre'].values())} {r['cpu_pre']} | cpu 30s after {sum(r['cpu_30'].values())} {r['cpu_30']}")
def med(k): return statistics.median(r[k] for r in rows)
print('MEDIAN main %d book %d reveal %d'%(med('main'),med('book'),med('reveal')))
agg=collections.defaultdict(list)
for r in rows:
    for k,v in r['probe'].items(): agg[k].append(v)
print('probe rows (median sync ms on UI isolate, start/end ms after main):')
for k,vs in sorted(agg.items(), key=lambda kv:-statistics.median(v['sync_us'] for v in kv[1])):
    print('  %-45s sync %7.1f ms  max %6.1f  cb %4d  start %6s end %6s'%(k,statistics.median(v['sync_us'] for v in vs)/1000,statistics.median(v['max_us'] for v in vs)/1000,statistics.median(v['callbacks'] for v in vs),statistics.median(v.get('start_ms',-1) for v in vs),statistics.median(v.get('end_ms',-1) for v in vs)))
