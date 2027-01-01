claim fix-speed95
start: 2027-01-01T23:10Z
worker: 00-C
instructions: FIX.md + notes/round29.md perf29 rules + notes/jan01.md section speed95
wip: wip/fix-speed95 379e95db0 (test 8a76780b1 + fix; branch perf/index-ring-0102)
done so far:
- env: Flutter 3.50.4, apt deps, WPE SDK + bookworm libs (SHOTS.md), library v41 seforim.db (sha ok) in /work/lib41
- local probe (never committed): lib/zz/paint_probe.dart, logs per second frames / painted objects / recorded layers (debugOnProfilePaint) + IDXMODE override
- test/work_status/work_status_repaint_test.dart: dev 3 of 4 fail (10 window paints per 10 ticks); merge spin already passes (SingleChildScrollView is a repaint boundary)
- root cause: relayout of the card text climbs to the window relayout boundary; RepaintBoundary alone = still 10, SizedBox.expand alone = still 10, both = 0
- bundles: /work/bundle-dev (dev+probe), /work/bundle-fix; runner /work/run.sh <dev|fix> <probe|noprobe> [maxs]
running: /work/run.sh dev probe 1300 (out /work/out/dev-probe)
next: run fix probe, then dev/fix noprobe 300s for clean CPU; TABLE.tsv + BODY + VERDICT; related tests vs base
heartbeat: 2027-01-01T23:30:24Z (loop)
