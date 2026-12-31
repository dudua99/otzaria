speeddaf31 measurement (not for PR).
Code: upstream/dev aa70ad07f in worktree. Overlay: perf/action-probe-btn @ f1509e686 files (tool/perf_probe/run_action_probe.sh, compare_action_probe.py, fetch_real_library.sh with schema7->schema8, setup_linux_probe_env.sh, integration_test/support/action_probe.dart) + quiet.patch (apply with -p3 then move action_probe.dart back) + measure_counters.patch (IntegratedPageReader.debugRequests, local only) + daf_test.dart -> integration_test/action_probe/.
Library: SeforimLibrary v45-20261229144852 (fetch45.sh). Pages only for the 5 Torah books.
Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/daf_test.dart --release v45-20261229144852 --cpu normal|weak --data real --runs 3 --out X.tsv
