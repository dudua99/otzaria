import re,sys,statistics as S
for f in sys.argv[1:]:
    d={}
    for l in open(f):
        m=re.match(r'OPEN (\S+ ?\S*)\|q=(\S*)\|rep=(\d) loaded=(\d+)ms painted=(\d+)ms.*?open\+3s frames=(\d+).*?build\[avg=([\d.]+).*?sum=([\d.]+)\] raster\[avg=([\d.]+)',l)
        if m:
            k=(m[1],m[2]); d.setdefault(k,{'load':[],'paint':[],'obuild':[],'oraster':[],'swall':[],'sbuild':[],'sraster':[]})
            d[k]['load'].append(int(m[4])); d[k]['paint'].append(int(m[5])); d[k]['obuild'].append(float(m[8])); d[k]['oraster'].append(float(m[9])); last=k
        m=re.match(r'SCROLL .*wall=(\d+)ms.*?build\[avg=([\d.]+).*?raster\[avg=([\d.]+)',l)
        if m:
            d[last]['swall'].append(int(m[1])); d[last]['sbuild'].append(float(m[2])); d[last]['sraster'].append(float(m[3]))
    print('==',f)
    for k,v in d.items():
        print(f"{k[0]:<12} q={k[1]:<5} " + ' '.join(f"{n}={S.median(x):.1f}" for n,x in v.items() if x) + f"  load_all={v['load']} paint_all={v['paint']}")
