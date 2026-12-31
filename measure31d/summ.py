import sys,csv,statistics as st,re,glob,os
# usage: summ.py <tsv> <workdir>
tsv,work=sys.argv[1],sys.argv[2]
rows=list(csv.DictReader(open(tsv),delimiter='\t'))
acts={}
for r in rows:
    if r['phase'] not in ('warm','cold'): continue
    if r.get('error'): continue
    acts.setdefault(r['action'],[]).append(r)
def med(xs):
    xs=[float(x) for x in xs if x not in ('',None)]
    return st.median(xs) if xs else float('nan')
builds={}
for log in sorted(glob.glob(os.path.join(work,'run-*/app.log'))):
    for line in open(log,errors='replace'):
        m=re.search(r'\] \S+ (.+?): built (\d+)',line)
        if m: builds.setdefault(m.group(1),[]).append(int(m.group(2)))
rest=[]
for log in sorted(glob.glob(os.path.join(work,'run-*/app.log'))):
    for line in open(log,errors='replace'):
        if '[REST]' in line: rest.append(line.split('[REST]')[1].strip()[:200])
print('action\tn\treaction_med\tquiet_med\tblock_med\tcpu_med\tbuild_ms_med\tbuilt_elements(per run)')
for a,rs in acts.items():
    print(f"{a}\t{len(rs)}\t{med(r['reaction_ms'] for r in rs):.1f}\t{med(r['quiet_ms'] for r in rs):.1f}\t{med(r['ui_block_ms'] for r in rs):.1f}\t{med(r['cpu_ms'] for r in rs):.0f}\t{med(r['max_build_ms'] for r in rs):.1f}\t{builds.get(a,[])}")
for r in rest: print('REST',r)
