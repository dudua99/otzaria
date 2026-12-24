#!/usr/bin/env python3
# per thread-name group: nice values seen, max cpu ticks (utime+stime) per tid summed. usage: nice_table.py thr.txt
import re, sys, collections
nices = collections.defaultdict(collections.Counter); cpu = collections.defaultdict(dict)
for line in open(sys.argv[1]):
    if line.startswith('=='): continue
    p = line.split()
    if len(p) < 5: continue
    tid, comm, ut, st, ni = p[0], ' '.join(p[1:-3]), int(p[-3]), int(p[-2]), int(p[-1])
    g = re.sub(r'\d+$', '#', comm)
    nices[g][ni] += 1
    cpu[g][tid] = max(cpu[g].get(tid, 0), ut + st)
tot = sum(sum(v.values()) for v in cpu.values()) or 1
for g in sorted(nices, key=lambda g: -sum(cpu[g].values())):
    t = sum(cpu[g].values())
    print(f"{g:24s} nice={dict(nices[g])} threads={len(cpu[g])} cpu={t/100:.1f}s ({100*t/tot:.1f}%)")
