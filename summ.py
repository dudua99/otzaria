import csv,statistics,sys,glob
rows=[]
for f in glob.glob('/home/user/w/res/probe*-*.tsv'):
    if 'smoke' in f: continue
    tree='dev' if '/probe-' in f else 'branch'
    for r in csv.DictReader(open(f),delimiter='\t'):
        r['tree']=tree; rows.append(r)
def med(v): 
    v=[float(x) for x in v if x not in ('',None)]
    return (statistics.median(v), min(v), len(v)) if v else None
print("cpu\taction\ttree\tn\treaction med(min)\tui_block med(min)\tmax_build med(min)\tui_cpu med\trss med\trebuilds")
for cpu in ['normal','weak']:
  for act in ['links submenu','commentators submenu']:
    for tree in ['dev','branch']:
      sel=[r for r in rows if r['cpu']==cpu and r['action']==act and r['tree']==tree]
      t=[r for r in sel if r['phase']!='builds' and not r['error']]
      b=[r['rebuilds'] for r in sel if r['phase']=='builds' and r['rebuilds']]
      if not t: continue
      f=lambda k: med([r[k] for r in t])
      fmt=lambda m: f"{m[0]:.0f} ({m[1]:.0f})" if m else '-'
      print(f"{cpu}\t{act}\t{tree}\t{len(t)}\t{fmt(f('reaction_ms'))}\t{fmt(f('ui_block_ms'))}\t{fmt(f('max_build_ms'))}\t{fmt(f('ui_cpu_ms'))}\t{fmt(f('rss_mb'))}\t{'/'.join(b)}")
