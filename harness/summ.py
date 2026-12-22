import re,sys,statistics as st,glob,os
def med(v): return st.median(v) if v else float('nan')
for f in sys.argv[1:]:
    L=open(f,encoding='utf-8').read().splitlines()
    head=[l for l in L if l.startswith('label=')]
    cases={}
    for l in L:
        m=re.match(r'OPEN (.+)\|q=(.*)\|rep=(\d+) loaded=(\d+)ms painted=(\d+)ms .*?build\[avg=([\d.]+).*?sum=(\d+)\] raster\[avg=([\d.]+)',l)
        if m:
            k=(m[1],m[2]); c=cases.setdefault(k,{'load':[],'paint':[],'obuild':[],'oraster':[],'swall':[],'sraster':[]})
            c['load'].append(int(m[4])); c['paint'].append(int(m[5])); c['obuild'].append(int(m[7])); c['oraster'].append(float(m[8]))
        m=re.match(r'SCROLL (.+)\|q=(.*)\|rep=(\d+) wall=(\d+)ms .*?raster\[avg=([\d.]+)',l)
        if m:
            c=cases[(m[1],m[2])]; c['swall'].append(int(m[4])); c['sraster'].append(float(m[5]))
    print('==',os.path.basename(f), head[0].split(' mode=')[-1] if head else '', 'finished' if any('finished' in l for l in L) else 'NOT FINISHED')
    for k,c in cases.items():
        print(f"  {k[0]:<12} q={k[1]:<5} load={med(c['load']):.0f} paint={med(c['paint']):.0f} obuildsum={med(c['obuild']):.0f} oraster={med(c['oraster']):.1f} swall={med(c['swall']):.0f} sraster={med(c['sraster']):.1f}  load_all={c['load']} paint_all={c['paint']}")
