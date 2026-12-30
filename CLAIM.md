claim: fix-perf30-weak 2026-12-30T00:05:56Z
instructions: WORKER.md + notes/round29.md perf29 rules + notes/new29d.md section perf30-weak + btn-areas.md + perf-avoid-files.md
plan: Linux profile build of dev, library v44, CPU-limited, 10 actions x7, worst three -> profile + fix. Branch perf/weak-3012. Result prbody/perf30-weak-fix
wip: wip/fix-perf30-weak (not yet)
heartbeat 2026-12-30T00:09:40Z
done so far:
- env: tool/perf_probe/setup_linux_probe_env.sh OK, Flutter 3.50.1 /opt/flutter, library v44 + index via fetch_real_library.sh
- probe tool files taken from origin perf/action-probe-btn @ f1509e686 (tool/perf_probe + integration_test), scenario integration_test/action_probe/weak_test.dart (10 actions; dev moved: find-ref is FindRefPanel, library rows are LibraryBookRow)
next: build profile + run --cpu weak --runs 7, table, worst 3 -> profile
heartbeat: 2026-12-30T00:27:36Z (loop, build/measure running)
heartbeat: 2026-12-30T00:42:39Z (loop, build/measure running)
