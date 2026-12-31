import sys, re, collections
# per action (BEGIN..next BEGIN, includes reset), count renders, dups (same page+w+h), text loads
for path in sys.argv[1:]:
    cur=None; stats=collections.OrderedDict()
    for line in open(path, errors='replace'):
        m=re.search(r'\[PDF32\] BEGIN (.*)', line)
        if m:
            cur=m.group(1).strip(); occ=stats.setdefault(cur, [])
            occ.append(dict(r=0, seen=collections.Counter(), t=0, tseen=collections.Counter(), hi=0)); continue
        if re.search(r'\[PDF32\] END ', line): cur=None; continue
        if cur is None: continue
        d=stats[cur][-1]
        m=re.search(r'\[PDF32R\] render p=(\d+) w=(\d+) h=(\d+) fw=(\S+) prio=\S+\.(\w+)', line)
        if m:
            d['r']+=1; d['seen'][(m.group(1),m.group(2),m.group(3))]+=1
        m=re.search(r'\[PDF32R\] text p=(\d+)', line)
        if m: d['t']+=1; d['tseen'][m.group(1)]+=1
    print('==', path)
    for k,occ in stats.items():
        rs=[d['r'] for d in occ]; dup=[sum(v-1 for v in d['seen'].values()) for d in occ]
        ts=[d['t'] for d in occ]; tdup=[sum(v-1 for v in d['tseen'].values()) for d in occ]
        print(f'{k:32s} renders={rs} dupRenders={dup} texts={ts} dupTexts={tdup}')
