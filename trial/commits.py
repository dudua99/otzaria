#!/usr/bin/env python3
# commit durations and books per commit from app-<kind>-*.log of a series dir
import glob, re, sys, statistics as st
M = sys.argv[1]
for k in ("B", "P"):
    cs, out = [], []
    for f in sorted(glob.glob(f"{M}/app-{k}-*.log")):
        t = open(f, errors="replace").read()
        c = [(int(a), int(b), int(ms)) for a, b, ms in re.findall(r"commit אחרי (\d+) ספרים \((\d+) מסמכים\): (\d+)ms", t)]
        cs += [x[2] for x in c]
        out.append(f"{f.rsplit('/',1)[1]}: " + ", ".join(f"{a}b/{ms}ms" for a, b, ms in c))
    print(f"{k}: commits={len(cs)} median={st.median(cs) if cs else '-'} max={max(cs) if cs else '-'} all={sorted(cs)}")
    for o in out: print("   ", o)
