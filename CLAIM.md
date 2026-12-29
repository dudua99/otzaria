claim: fix-hang-build by worker 99-U7 (started 2026-12-29T16:02Z)
instructions: FIX.md + notes/hang29.md (rules + section hang-build) + notes/in/<N>.md
wip: wip/fix-hang-build d2871ec5d2 (test/perf_hang/hang_build_probe_test.dart on upstream/dev 26b643ca2)
done so far:
- reporter build = 4630305394 (#8286 "463030539460-dirty", 0.9.98+99803, 2.11, Flutter 3.47.7); 2605770176, 5289d278d6, a0c2de594 are NOT in it, all in dev (and in tags 0.9.98.3+14/+9901..)
- dev synthetic 4507 lines, 0-300 loaded, 1600x900: regular open 1942 el/38 rows; far-jump 4797 el/117 rows; continuous far-jump 30 el; pageshape far-jump 1876 el/134 rows; close regular 2330 unmounted
next: run the same probe on 4630305394 with Flutter 3.47.7 (/opt/fl347), adapt harness (pinLeftPane, stubs); then split+4 commentators, 3-tab restore, v44 data
heartbeat: 2026-12-29T16:07:33Z
