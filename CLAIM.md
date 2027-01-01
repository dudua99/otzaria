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
