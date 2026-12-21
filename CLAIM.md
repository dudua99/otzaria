claimed: 2026-12-21T22:56:40Z by worker 99-U7
what: 7965b real-app repro at 1536x864 (C04/C07)
wip: wip/fix-7965b (none yet)
instructions: FIX.md + notes/7965b.md
next: setup flutter + SHOTS.md env

update 2026-12-21T23:02:43Z:
done so far: env ready on this container: flutter 3.50.1, WPE+lunar libs, library v44 (all sha256 match manifests) + index; base=upstream/dev 96f094866 with extended CMDBG prints
next: write harness shots_7965b_test.dart (1536x864, find-ref C04 with selectLine, C07 double-click, xdotool real right-clicks) and run
heartbeat: 2026-12-21T23:19:53Z (loop)

update 2026-12-21T23:27:33Z:
done so far: harness /tmp/w/base/integration_test/shots_7965b_test.dart runs real app 1536x864 with xdotool real clicks; C04 first right-click on selected (find-ref selectLine, idx 52) = full menu 12 entries; links→שבת כא: opened; tab-header click closes Rambam tab (investigating)
next: finish C04 back x4 + C07, collect CMDBG; push harness to wip/fix-7965b
heartbeat: 2026-12-21T23:34:56Z (loop)
