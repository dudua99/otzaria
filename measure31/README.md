speed31 measurement (not for PR).
Tools: perf/action-probe-btn @ f1509e686 (tool/perf_probe/run_action_probe.sh, integration_test/support/action_probe.dart).
Overlay onto a worktree of the code to measure: copy action_probe.dart (+ action_probe_quiet.patch: env ACTION_PROBE_QUIET_NO_LAG=1 stops the 2 ms lag sampler before the quiet check), run_action_probe.sh, compare_action_probe.py, and reading_test.dart -> integration_test/action_probe/.
Env: tool/perf_probe/setup_linux_probe_env.sh + fetch_real_library.sh (v44-20261218123905, no index).
