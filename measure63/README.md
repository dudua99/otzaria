speed63 measurement (not for PR). Base: perf/round-0101 = PR #8678 head 35ffe1b87.
Tools: perf/action-probe-btn @ f1509e686 (integration_test/support/action_probe.dart, tool/perf_probe/*.sh) + action_probe_quiet.patch (from speed31).
Scenario: measure63/reading_test.dart -> integration_test/action_probe/reading_test.dart. It is speed31's reading_test with:
  - _openCommentaries(): after opening, tab.applyCommentaryOpening(up to 4 of רש"י/רמב"ן/אבן עזרא/ספורנו/תוספות/רשב"ם) and waits for the pane (speed31 never had the pane open: active=0 panel=0)
  - [STATE] per bloc state in the tail (what changed), [FRAME] frames with build >= 20 ms (timestamps are engine clock, use differences only)
  - main(): ברכות, בראשית scroll + tail בראשית (no PDF)
Env: tool/perf_probe/setup_linux_probe_env.sh; tool/perf_probe/fetch_real_library.sh (v44-20261218123905); apt libgtk-3-dev.
Run: flutter build linux --profile --no-pub --target=integration_test/action_probe/reading_test.dart --dart-define=SENTRY_DSN= --dart-define=INTEGRATION_TEST_SHOULD_REPORT_RESULTS_TO_NATIVE=false
     ACTION_PROBE_QUIET_NO_LAG=1 tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reading_test.dart --cpu weak --data real --runs 2 --warm 2 --no-build --out comm-weak.tsv
data/base-weak = same scenario WITHOUT _openCommentaries (pane closed, speed31 conditions); data/comm-weak = pane open; tail1/tail2 = tail only with [STATE]/[FRAME].
