Commands (from a checkout of the branch with `git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test` and scenario/notes_test.dart copied to integration_test/action_probe/):
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/notes_test.dart --cpu normal --runs 5 --warm 2 --only 'print dialog open' --out after-normal.tsv
  tool/perf_probe/run_action_probe.sh ... --cpu weak --no-build --out after-weak.tsv
  (before: same with lib/printing/view/printing_screen.dart from upstream/dev 5d1510840)
  python3 tool/perf_probe/compare_action_probe.py b7-normal.tsv a7-normal.tsv
Files: a7-* = after (f23867b62), b7-* = before (dev), same session, 5 launches each. b2/b3 = scout runs of all 4 actions (dev).
probe 'owners' attribution: scenario/probe-owners-local.diff (local change of integration_test/support/action_probe.dart, never committed).
