speed35 measurement (not for PR). Base: upstream/dev b4d907044.
Tools: perf/action-probe-btn (tool/perf_probe/*, integration_test/support/action_probe.dart) + measure31/action_probe_quiet.patch of wip/fix-speed31.
Overlay: speed35_test.dart -> integration_test/action_probe/, local_instrumentation.diff.txt applied to lib (prints [S35] db requests + load phases).
Run: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/speed35_test.dart --cpu normal|weak --runs N --warm 1 --out <tsv>
