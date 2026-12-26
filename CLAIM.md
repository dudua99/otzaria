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
