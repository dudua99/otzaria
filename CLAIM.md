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
- dev probe run done (/work/out/dev-probe): index phase every tick re-records a 1280x720 RenderOpacity layer (whole window) ~3.6 frames/s, 1144 painted objects/s; merge phase already records only the 276x70 scroll view layer (12 fps). index ends ~570s, merge ~718s
- no open PR touches lib/work_status; merge-tree: no new conflict (13 PRs conflict with dev already)
- fix probe run: index 384 painted objects/s (dev 1045), window layer no longer re-recorded; merge llvmpipe 2.68 cores = unchanged (full-frame software raster, not paint)
- related tests: branch 321 pass, dev 317 pass; ui_lint 0 new
running: chain: dev noprobe then fix noprobe (marker /work/chain.done), ~00:16Z
next: compare llvmpipe/ui cores in index phase dev vs fix (analyze.py <out> with the time window of the probe run phases); decide READY vs no change; TABLE/BODY/VERDICT
heartbeat: 2027-01-02T00:00:30Z (loop)
heartbeat: 2027-01-02T00:15:33Z (loop)
