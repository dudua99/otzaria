claim: speed82 by worker 00-B
started: 2027-01-01T17:13:16Z
instructions: notes/jan01.md speed81/speed82 (rules of speed43-45 + 11:10Z), notes/round29.md perf rules
plan: idle background work after start — read older TABLE.tsv (speed45), measure, table, remove only work that is not needed
wip: wip/speed82 (none yet)
next: read older TABLE.tsv files
2027-01-01T17:18:22Z: base upstream/dev b4e720777. Scripts reused from wip/fix-speed45 (measure/*). Env: flutter 3.50.1 in /opt/flutter, WPE runtime 2.48.7 + lunar libicu72/libavif15/libdav1d6 + noble libjpeg62 into /opt/wpe-sdk/lib. lib v44 into /root/lib44.
done so far: read speed45/speed48/speed68/idle32/perf30-first2 verdicts (idle steady-state already clean; speed48: post-show work N=680ms UI in 30s; buildBookOrder built twice = 1-3ms UI).
next: flutter build linux --profile (plain + Zone-counter instrumented copy), then measure the first 180 s after start with no input: timers, isolates, DB/file reads.
heartbeat: 2027-01-01T17:33:39Z (loop)
heartbeat: 2027-01-01T17:48:42Z (loop)
2027-01-01T17:50:44Z done: prbody/speed82-fix 2200eac49 (SCOUT DONE, no code; wip/speed82 @ 010dd37cc)
