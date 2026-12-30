perf30-joinB measurement. Worktree /home/user/m = upstream/dev or perf/reader-rebuilds-3012 + untracked probe files from
origin/perf/action-probe-btn (integration_test/support/action_probe.dart, tool/perf_probe/{run_action_probe.sh,fetch_real_library.sh,compare_action_probe.py})
+ joinb_test.dart in integration_test/action_probe/. Setup: tool/perf_probe/setup_linux_probe_env.sh, prepare_native_build_dependencies.py --mode profile.
run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/joinb_test.dart --cpu normal --data real --runs 1 --warm 2 --count-builds --out r/<side><i>.tsv
(alternate dev / branch, 3+ per side, plus --cpu weak)
