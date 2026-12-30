import json,sys
rows=[json.loads(l) for l in open(sys.argv[1])]
print('label\trss_mb\tanon_mb\tfile_mb\tdart_heap_mb\tdart_ext_mb')
for r in rows:
    sp=dict(x.split(':') for x in r.get('rssSplit','').split() if ':' in x)
    a=int(sp.get('RssAnon','0kB')[:-2])//1024; f=int(sp.get('RssFile','0kB')[:-2])//1024
    print(f"{r['label']}\t{r['rssMb']}\t{a}\t{f}\t{r['mainHeapMb']}\t{r['mainExtMb']}")
cyc=[r for r in rows if r['label'].startswith('cycle_')]
if len(cyc)>2:
    import statistics
    xs=list(range(len(cyc)))
    for key in ['mainHeapMb','rssMb']:
        ys=[c[key] for c in cyc]; mx=statistics.mean(xs); my=statistics.mean(ys)
        slope=sum((x-mx)*(y-my) for x,y in zip(xs,ys))/sum((x-mx)**2 for x in xs)
        print(f'slope {key} per cycle: {slope:.2f} MB (first {ys[0]} last {ys[-1]})')
    # app classes instance trend cycle 2 -> last
    a=cyc[1]['classes']; b=cyc[-1]['classes']
    g=[(k,a.get(k,[0,0])[0],b[k][0]) for k in b if b[k][0]>a.get(k,[0,0])[0]]
    g.sort(key=lambda x:-(x[2]-x[1]))
    print('instance growth cycle2->last (top 15):')
    for k,x,y in g[:15]: print(f'  {k}: {x} -> {y}')
