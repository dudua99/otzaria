claim: fix-perf30-shape
time: 2026-12-30T03:10:38Z
worker: 99-U7
what: perf30-shape (notes/new29d.md) continue wip/fix-perf30-weak @ f4d23b049
instructions: notes/round29.md perf29 + notes/new29d.md perf30-shape
instructions: notes/new29d.md perf30-shape + round29 perf29
finding: weak_test 'open page shape' tapped 'צורת הדף' (Talmud daf view, data not in v44); page shape = 'תצוגת טורים' (PageShapeScreen). new scenario integration_test/action_probe/shape_test.dart
running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/shape_test.dart --cpu weak --runs 3 --warm 2 --out /tmp/ap/shape-dev.tsv (tool = origin/perf/action-probe-btn checkout)
heartbeat: 2026-12-30T03:12:22Z
heartbeat: 2026-12-30T03:27:24Z (loop)
heartbeat: 2026-12-30T03:42:27Z (loop)
done: prbody/perf30-shape-fix 747c6c001 (2026-12-30T03:57:02Z)
