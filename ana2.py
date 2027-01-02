import sys,collections
N=sys.argv[1]; d='/work/out/'+N
t0=int(open(d+'/meta.txt').read().split('t0=')[1].split()[0])
st=[l.rstrip('\n').split('\t') for l in open(d+'/states.tsv')]
T=lambda x:(int(x[0])-t0)/1000
idx=[T(x) for x in st if x[1].startswith('IndexingInProgress')]
comp=[T(x) for x in st if x[1].startswith('IndexingComplete')]
sp=[(T(x),x[2][:60]) for x in st if x[1]=='SPINNERS']
sys_=[l.split('\t') for l in open(d+'/system.tsv')]
S=[(int(a)/1000,int(b)) for a,b,*_ in sys_]
thr=collections.defaultdict(lambda:collections.Counter())
for l in open(d+'/threads.tsv'):
    p=l.rstrip('\n').split('\t')
    if len(p)<3 or not p[2]: continue
    n=p[1]; g='llvmpipe' if n.startswith('llvmpipe') else 'raster' if n.startswith('io.flutter.rast') else 'merge' if n.startswith('merge_thread') else 'main' if n=='otzaria' else None
    if g: thr[int(p[0])/1000][g]+=int(p[2])
ts=sorted(thr)
def near(lst,t): return min(lst,key=lambda x:abs(x-t))
def cores(a,b):
    sa=near([s[0] for s in S],a); sb=near([s[0] for s in S],b)
    pa=dict(S)[sa]; pb=dict(S)[sb]; out={'process':round((pb-pa)/100/(sb-sa),2)}
    ta=near(ts,a); tb=near(ts,b)
    for g in ('llvmpipe','raster','main','merge'): out[g]=round((thr[tb][g]-thr[ta][g])/100/(tb-ta),2)
    return out
s0=idx[0]; c=comp[0]
# merge end: last spinner->none after complete, else process idle
mend=[t for t,s in sp if t>c and s=='none']
mend=mend[0] if mend else None
# independent end: first sample after complete from which the process uses < 0.2 core
idle=None
for (a,pa),(b,pb) in zip(S,S[1:]):
    if a>c+3 and (pb-pa)/100/(b-a)<0.2: idle=a; break
print(f' process idle from {idle}s (merge by CPU {idle-c if idle else None:.0f}s)')
mend=mend or idle
print(f'{N}: indexing {s0:.1f}->{c:.1f} = {c-s0:.0f}s; merge(after IndexingComplete, spinner shown until) {mend}; merge {mend-c if mend else None}')
print(' spinners:',sp)
print(' cores indexing',cores(s0+5,c-2))
if mend: print(' cores merge',cores(c+3,mend-2)); print(' cores after',cores(mend+3,S[-1][0]))
