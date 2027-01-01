claim: idxapp0101 (worker 00-C) 2027-01-01T21:26:59Z
instructions: WORKER.md + notes/jan01.md section idxapp0101 + prbody/idxtime0101-fix
plan: two real-app runs (normal, economy) of the first index build, where the time goes; table, no code
next: read prbody/idxtime0101-fix, setup
progress 2027-01-01T21:33:24Z:
wip: wip/fix-idxapp0101 026ceca
done so far:
- env: Flutter 3.50.4, WPE 2.48.7 + bookworm sonames per SHOTS.md, library v41 (sha ok) in /work/lib41
- probe.patch (timings) applied on dev d568bacbf; debug build running
next: run.sh normal (~15-25 min), then run.sh econ (~25 min); table from events.tsv + threads.tsv; compare with idxtime0101 (567/984 s harness) and firstup0101 (1470 s with test binding)
heartbeat: 2027-01-01T21:48:42Z (loop: real-app index runs /work/run.sh)
progress 2027-01-01T22:00:50Z:
- normal run in app (debug, no test binding): indexing 508 s + merge 163 s = 680 s (harness 452+115); 41 syncs = 2.4 s total, readIndexed 0.25 s
- llvmpipe (software GL in Xvfb) 812 s CPU in 700 s: work-status overlay progress every 100 ms, and indeterminate spinner during merge (indexing_work_status.dart isFinalizing) = 2.7 cores
- app order != id order (stamp ef7a2ad vs 15fc796f)
next: econ run (running), then rebuild with IDXNOANIM + order dump, app normal IDXNOANIM run, harness with app order; then prbody
heartbeat: 2027-01-01T22:03:45Z (loop: real-app index runs /work/run.sh)
heartbeat: 2027-01-01T22:18:48Z (loop: real-app index runs /work/run.sh)
heartbeat: 2027-01-01T22:33:51Z (loop: real-app index runs /work/run.sh)
done: prbody/idxapp0101-fix 6274b25 (2027-01-01T22:34:44Z)
