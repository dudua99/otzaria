import sys,re,collections
# per act: bloc ms (act->finish), db reqs before finish (by kind), db reqs between finish and the sample line, probe metrics
for path in sys.argv[1:]:
  lines=open(path,encoding='utf-8',errors='replace').read().splitlines()
  cur=None; out=[]
  for l in lines:
    m=re.match(r'\[S35\] act (\S.*) (\d+)$',l)
    if m:
      cur=dict(name=m.group(1),t0=int(m.group(2)),pre=collections.Counter(),post=collections.Counter(),fin=None,phases=[]);continue
    if cur is None: continue
    m=re.match(r'\[S35\] (phase \S+|finish \S+) \d+ (\d+)$',l)
    if m:
      t=int(m.group(2))
      if m.group(1).startswith('finish') and cur['fin'] is None: cur['fin']=t
      else: cur['phases'].append((m.group(1)[6:],(t-cur['t0'])//1000))
      continue
    m=re.match(r'\[S35\] db (req|batch|temp) (.*) (\d+)$',l)
    if m:
      k=m.group(1)+' '+m.group(2).strip()[:200]
      if k=='req batch': continue
      (cur['pre'] if cur['fin'] is None else cur['post'])[k]+=1; continue
    m=re.search(r'\] \S+ (\S+\|.*) (cold|warm)#\d+ reaction=(\S+) content=(\S+).*ui_cpu=(\S+) build=(\S+) raster=(\S+)',l)
    if m:
      bloc=(cur['fin']-cur['t0'])//1000 if cur['fin'] else -1
      out.append((m.group(1),m.group(2),(float(m.group(4)) if m.group(4)!="null" else -1),bloc,(float(m.group(5)) if m.group(5)!="null" else -1),(float(m.group(6)) if m.group(6)!="null" else -1),(float(m.group(7)) if m.group(7)!="null" else -1),sum(cur['pre'].values()),sum(cur['post'].values()),dict(cur['pre']),dict(cur['post']),cur['phases']))
      cur=None
  for o in out:
    print('\t'.join(str(x) for x in o[:9]))
  if '-v' in sys.argv: pass
  allpre=collections.Counter(); allpost=collections.Counter()
  for o in out: allpre.update(o[9]); allpost.update(o[10])
  print('PRE',allpre.most_common()); print('POST',allpost.most_common())
