claim: fix-min30
started: 2026-12-30T10:10:54Z
worker: 99-U1
instructions: FIX.md + notes/round29.md perf29 rules + notes/pal30.md section min30
plan: measure work while minimised/hidden, remove only unnoticeable sources, perf/minimised-3012, TABLE.tsv
heartbeat: 2026-12-30T10:12:26Z
done so far:
- read perf29-idle + btn-idle results (minimised 5 min: 0.09 s CPU, 0 frames on Linux)
- inventory of Timer.periodic in lib (grep), branch perf/minimised-3012 from upstream/dev bcaafd11b (local)
next: inventory of Future.delayed loops / watchers / WebView lifecycle; build Flutter 3.50.1 env
