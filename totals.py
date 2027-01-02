import sys, collections
def load(d):
    s=collections.defaultdict(dict)
    for l in open(d+'/threads.tsv'):
        p=l.rstrip('\n').split('\t')
        if len(p)<3 or not p[2]: continue
        s[int(p[0])/1000][p[1]]=int(p[2])
    return s
def g(n):
    n=n.split('|')[0]
    return 'llvm' if n.startswith('llvmpipe') else 'ui' if n=='otzaria' else 'rast' if n.startswith('io.flutter.rast') else 'dw' if n=='DartWorker' else 'merge' if n.startswith('merge_thread') else 'oth'
print('run\tindex_s\tindex_llvm_cpu_s\tindex_ui_cpu_s\tindex_llvm_cores\tmerge_s\tmerge_llvm_cores')
for d in sys.argv[1:]:
    s=load(d); ts=sorted(s); inc=[]
    for i in range(1,len(ts)):
        t0,t1=ts[i-1],ts[i]; c=collections.Counter()
        for n,v in s[t1].items():
            if n in s[t0] and v>=s[t0][n]: c[g(n)]+=v-s[t0][n]
        inc.append((t0,t1,c))
    dw_end=max(t1 for t0,t1,c in inc if c['dw']>20)   # >0.04 core over 5s
    m=[(t0,t1) for t0,t1,c in inc if c['merge']>100]
    ms,me=(min(a for a,b in m),max(b for a,b in m)) if m else (None,None)
    ie=ms if ms else dw_end
    I=[x for x in inc if x[0]>=10 and x[1]<=ie]; M=[x for x in inc if ms and x[0]>=ms and x[1]<=me]
    il=sum(c['llvm'] for _,_,c in I)/100; iu=sum(c['ui'] for _,_,c in I)/100; isec=sum(b-a for a,b,_ in I)
    msec=sum(b-a for a,b,_ in M); ml=sum(c['llvm'] for _,_,c in M)/100
    print(f"{d.split('/')[-1]}\t{isec:.0f}\t{il:.0f}\t{iu:.0f}\t{il/isec:.2f}\t{msec:.0f}\t{(ml/msec if msec else 0):.2f}")
