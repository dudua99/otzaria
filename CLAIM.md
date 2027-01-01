claim fix-speed95
start: 2027-01-01T23:10Z
worker: 00-C
instructions: FIX.md + notes/round29.md perf29 rules + notes/jan01.md section speed95
wip: wip/fix-speed95 (after the first commit)
done so far:
- env: Flutter 3.50.4, apt deps, WPE SDK + bookworm libs (SHOTS.md), library v41 seforim.db (sha ok) in /work/lib41
- local probe (never committed): lib/zz/paint_probe.dart, logs per second frames / painted objects / recorded layers (debugOnProfilePaint) + IDXMODE override
running: flutter build linux --debug of upstream/dev d568bacbf + probe (log /work/build-dev.log)
next: measure dev: real app, empty index, normal mode, per-thread CPU + paint probe during index and merge; then RepaintBoundary + count test, measure again
