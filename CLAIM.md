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
progress 2026-12-30T00:50:15Z
wip: wip/fix-perf30-weak 9d37f0f04 (scenario only). Tool = untracked copy of origin perf/action-probe-btn f1509e686 (tool/perf_probe + integration_test) + tool/perf_probe/vm_profile_actions.py (local)
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/weak_test.dart --cpu weak --runs 3 --warm 2 --count-builds --out /tmp/ap/weak-before.tsv (run 1 of 3 done)
findings run 1 (weak, median max_build ms): open from library 185, commentary pane 183, find-ref panel 176 (25 frames, cpu 10.4 s vs ~5.5 s; reopen re-searches because recordOpen bumps FindRefPreferenceStore.revision -> shownOrderIsStale), find-ref open 123, scroll 84, settings 82, switch 79, search panel 78, close tab 10. page shape setup fails (view-mode menu row not found on weak).
next: CPU profile (VM service getCpuSamples) of the worst three, cause + fix one commit each
heartbeat: 2026-12-30T00:57:41Z (loop, build/measure running)
heartbeat: 2026-12-30T01:12:43Z (loop, build/measure running)
done: prbody/perf30-weak-fix 3552c07b5fdcdc230aebe332eee21a56c11f4797 (PARTIAL, no code) 2026-12-30T01:18:29Z
