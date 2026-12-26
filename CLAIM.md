claim: 2026-12-26T21:04:43Z UTC worker 00-E
item: btn-widgets2 perf (weak rerun of btn-widgets)
instructions: notes/btn-widgets2.md + notes/btn.md + notes/round24.md
wip: wip/fix-btn-widgets2 (none yet)
done so far:
- claimed
next: build env + probe tools (perf/action-probe-btn f1509e686), scenario wip/fix-btn-widgets:btn-widgets/widgets_test.dart
heartbeat: 2026-12-26T21:05:50Z
- worktrees: /home/user/bw = perf/search-field-caret-btn-widgets 84b98d644 (after), /home/user/bwb = 33c88bb0f (before); both + tools from perf/action-probe-btn f1509e686 + scenario wip/fix-btn-widgets:btn-widgets/widgets_test.dart (uncommitted)
- running: setup_linux_probe_env.sh, fetch_real_library.sh --with-index
next: flutter pub get + prepare_native_build_dependencies.py --mode profile in both, build, then weak runs 5/side interleaved: run_action_probe.sh --scenario integration_test/action_probe/widgets_test.dart --cpu weak --data real --runs 1 --warm 2 --count-builds
heartbeat: 2026-12-26T21:16:23Z
- env ready, library v44+index ready, both profile builds done
- running: /home/user/bwlog/runs.sh (copy in wip/fix-btn-widgets2:runs.sh) — interleaved weak launches, each result pushed to wip/fix-btn-widgets2 as it finishes
next: when 10 TSVs exist: compare medians (python3 tool/perf_probe/compare_action_probe.py), update BODY.md of prbody/btn-widgets-fix with weak numbers + RELATED_COUNTS, VERDICT READY or BELOW THRESHOLD
heartbeat: 2026-12-26T21:23:16Z (loop)
heartbeat: 2026-12-26T21:33:13Z
- weak runs 2/5 per side done (results pushed to wip/fix-btn-widgets2); then normal reruns (runs2.sh) chained, because the old normal numbers came from the scenario with a book open
heartbeat: 2026-12-26T21:38:18Z (loop)
heartbeat: 2026-12-26T21:53:21Z (loop)
heartbeat: 2026-12-26T22:08:23Z (loop)
heartbeat: 2026-12-26T22:23:26Z (loop)
done: prbody/btn-widgets2-fix 9711bd2 (2026-12-26T22:31:03Z) — BELOW THRESHOLD
