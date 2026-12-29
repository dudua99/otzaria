import sys,statistics
def load(p):
    d={}
    for l in open(p,encoding='utf-8'):
        c=l.rstrip('\n').split('\t')
        if len(c)>5 and c[2]=='N': d[c[1]]=(int(c[3]),int(c[4]),int(c[5]))
    return d
fs=sys.argv[1:]; D=[load(f) for f in fs]
qs=[q for q in D[0] if all(q in d for d in D)]
for f,d in zip(fs,D):
    med=[d[q][1] for q in qs]; mn=[d[q][2] for q in qs]
    print(f, 'n',len(qs),'sum_median_ms %.0f'%(sum(med)/1000),'median_of_medians_ms %.2f'%(statistics.median(med)/1000),'p90 %.1f'%(sorted(med)[int(.9*len(med))]/1000),'sum_min_ms %.0f'%(sum(mn)/1000))
