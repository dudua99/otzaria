claim: fix-speed86 2027-01-01T18:45:44Z worker 00-D
instructions: notes/jan01.md speed84/85/86 + speed81 rules + notes/round29.md perf29
wip: wip/fix-speed86 6f5fc6cbf (probe test_driver/speed86_probe.dart on upstream/dev 8bd2d6a12)
done so far:
- older tables: speed43 (open window 210ms, other windows 75 widgets, no change), speed51 (close: no extra writes) — not re-measured
- remaining: move a tab to an EXISTING window + builds in other windows on move/open/close
next: flutter build linux --debug -t test_driver/speed86_probe.dart; flutter drive --use-application-binary build/linux/x64/debug/bundle/otzaria --driver test_driver/speed86_probe_test.dart (Xvfb :99, portable.marker)
heartbeat: 2027-01-01T18:49:20Z
done: prbody/speed86-fix 58d069d 2027-01-01T18:58:14Z (no change)
