import sys, collections
d=sys.argv[1]; step=float(sys.argv[2]) if len(sys.argv)>2 else 30
s=collections.defaultdict(dict)
for l in open(d+'/threads.tsv'):
    p=l.rstrip('\n').split('\t')
    if len(p)<3 or not p[2]: continue
    s[int(p[0])/1000][p[1]]=int(p[2])
ts=sorted(s)
def g(n):
    n=n.split('|')[0]
    return 'llvm' if n.startswith('llvmpipe') else 'ui' if n=='otzaria' else 'rast' if n.startswith('io.flutter.rast') else 'dw' if n=='DartWorker' else 'merge' if n.startswith('merge_thread') else 'oth'
b=collections.defaultdict(collections.Counter); sp=collections.Counter()
for i in range(1,len(ts)):
    t0,t1=ts[i-1],ts[i]; k=int(t1//step); sp[k]+=t1-t0
    for n,v in s[t1].items():
        if n in s[t0] and v>=s[t0][n]: b[k][g(n)]+=v-s[t0][n]
print('t\tui\tllvm\trast\tdw\tmerge\toth')
for k in sorted(b):
    print(f"{int(k*step)}\t"+'\t'.join(f"{b[k][c]/100/sp[k]:.2f}" for c in ['ui','llvm','rast','dw','merge','oth']))
