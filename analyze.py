import sys, collections
# usage: analyze.py <outdir> [t_from_s t_to_s]
d=sys.argv[1]
paint=[l.rstrip('\n').split('\t') for l in open(d+'/paint.tsv')][1:] if __import__('os').path.exists(d+'/paint.tsv') else []
phases=collections.OrderedDict()
for r in paint:
    t=int(r[0])/1000; ph=r[1]
    phases.setdefault(ph,[]).append((t,int(r[2]),int(r[3]),int(r[4]),int(r[6])))
print('phase\tsec\tframes/s\tobjects/s\tlayers/s\tMpx recorded/s')
for ph,rows in phases.items():
    n=len(rows)
    print(f"{ph}\t{n}\t{sum(r[1] for r in rows)/n:.1f}\t{sum(r[2] for r in rows)/n:.0f}\t{sum(r[3] for r in rows)/n:.1f}\t{sum(r[4] for r in rows)/n/1e6:.2f}")
# phase windows
win={ph:(rows[0][0],rows[-1][0]) for ph,rows in phases.items()}
if len(sys.argv)>3: win={'range':(float(sys.argv[2]),float(sys.argv[3]))}
samples=collections.defaultdict(dict)
for l in open(d+'/threads.tsv'):
    p=l.rstrip('\n').split('\t')
    if len(p)<3 or not p[2]: continue
    samples[int(p[0])/1000][p[1]]=int(p[2])
ts=sorted(samples)
def grp(name):
    n=name.split('|')[0]
    if n.startswith('llvmpipe'): return 'llvmpipe'
    if n.startswith('io.flutter.rast'): return 'raster'
    if n=='otzaria': return 'ui+platform'
    if n=='DartWorker': return 'dartworker'
    return 'other'
print('\nphase\tsec\t'+'\t'.join(['ui+platform','raster','llvmpipe','dartworker','other','total'])+'  (cores)')
for ph,(a,b) in win.items():
    acc=collections.Counter(); span=0
    for i in range(1,len(ts)):
        t0,t1=ts[i-1],ts[i]
        if t0<a or t1>b: continue
        span+=t1-t0
        for k,v in samples[t1].items():
            if k in samples[t0] and v>=samples[t0][k]: acc[grp(k)]+=v-samples[t0][k]
    if span<=0: continue
    cols=['ui+platform','raster','llvmpipe','dartworker','other']
    vals=[acc[c]/100/span for c in cols]
    print(f"{ph}\t{span:.0f}\t"+'\t'.join(f"{v:.2f}" for v in vals)+f"\t{sum(vals):.2f}")
