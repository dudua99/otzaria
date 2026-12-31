speed31d measurement (not for PR).
Tools: perf/action-probe-btn @ f1509e686 + wip/fix-speed31 measure31/action_probe_quiet.patch, overlaid on a worktree of upstream/dev aa70ad07f.
Scenario: measure31d/tabs20_test.dart -> integration_test/action_probe/. PDFs: python3 -I mk.py -> ~/sc/book0.pdf, copy to book1.pdf.
Run: ACTION_PROBE_QUIET_NO_LAG=1 tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs20_test.dart --cpu normal --runs 3 --count-builds --out ~/ap/dev-normal.tsv
