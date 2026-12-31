import sys, re, collections
# per action occurrence: total pdfium work (W lines), work of completed renders whose page+width is rendered AGAIN later in the same window (wasted)
for path in sys.argv[1:]:
    cur=None; res=collections.OrderedDict()
    for line in open(path, errors='replace'):
        m=re.search(r'\[PDF32\] BEGIN (.*)', line)
        if m: cur=m.group(1).strip(); ev=[]; res.setdefault(cur,[]).append(ev); continue
        if '[PDF32] END' in line: cur=None; continue
        if cur is None: continue
        m=re.search(r'\[PDF32W\] p=(\d+) w=(\d+) work=(\d+)us canceled=(\w+)', line)
        if m: ev.append((int(m.group(1)),int(m.group(2)),int(m.group(3)),m.group(4)=='true'))
    print('==',path)
    for k,occs in res.items():
        out=[]
        for ev in occs:
            tot=sum(e[2] for e in ev); wasted=0; n=0
            for i,e in enumerate(ev):
                if not e[3] and any(f[0]==e[0] and f[1]==e[1] for f in ev[i+1:]): wasted+=e[2]; n+=1
                if e[3]: wasted+=e[2]
            out.append(f'{len(ev)}r {tot/1000:.0f}ms wasted {n}r/{wasted/1000:.0f}ms')
        print(f'{k:30s}', ' | '.join(out))
