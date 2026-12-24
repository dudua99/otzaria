import csv,sys,statistics as st
cols=['content_ms','ui_cpu_ms','max_raster_ms','max_build_ms','ui_block_ms','frames','frames_over50','cpu_ms']
def load(p):
    d={}
    for r in csv.DictReader(open(p),delimiter='\t'):
        if r.get('error'): print('ERR',p,r['action'],r['error']); continue
        d.setdefault(r['action'],[]).append(r)
    return d
cpu=sys.argv[1]
a=load(f'/tmp/w/ap/probedev-{cpu}.tsv'); b=load(f'/tmp/w/ap/probe-{cpu}.tsv')
print(f'| {cpu} | action | metric | dev median [values] | branch median [values] | delta |')
print('|---|---|---|---|---|---|')
for act in a:
    for c in cols+['ui_cpu_per_frame']:
        def vals(rows):
            if c=='ui_cpu_per_frame': return [float(r['ui_cpu_ms'])/float(r['frames']) for r in rows]
            return [float(r[c]) for r in rows if r[c] not in ('','null')]
        va,vb=vals(a[act]),vals(b.get(act,[]))
        if not va or not vb: continue
        ma,mb=st.median(va),st.median(vb)
        f=lambda v:'%.1f'%v if v<100 else '%d'%round(v)
        print(f'| {cpu} | {act} | {c} | {f(ma)} [{", ".join(f(x) for x in va)}] | {f(mb)} [{", ".join(f(x) for x in vb)}] | {(mb-ma)/ma*100:+.0f}% |')
