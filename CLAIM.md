claim: speed78 (2027-01-01T13:27:05Z) worker 00-C
what: speed78 perf — library panel and finder: first opening and every key stroke (notes/jan01.md speed77/speed78, rules speed43-45 + 11:10Z)
instructions: WORKER.md + FIX.md + notes/jan01.md (speed43..45, 11:10Z, speed78) + notes/round29.md perf29
wip: wip/fix-speed78 (not yet)
done so far: -
next: read older TABLE.tsv (speed38, speed46, speed61), set up flutter, counting test
heartbeat: 2027-01-01T13:36:38Z
base: pr-8678 head 0b92e019e (Otzaria PR #8678, not merged yet), branch perf/panelopen-0101
finding 1: library panel _buildContent buildWhen rebuilds on isSearching false->true although with non-empty old results the output is identical: 4,090 builds (200 rows) per search start (probe test/zz_probe/speed78_library_probe_test.dart, local only)
per letter in library filter: 99 builds only (already lean, speed31b/46)
next: failing count test in test/library/view/library_results_rebuild_test.dart, then buildWhen fix; then find-ref panel open + library panel open breakdown
heartbeat: 2027-01-01T13:43:17Z
done so far: test 730d1a7d0 + fix 38052f9c1 on perf/panelopen-0101 (pushed as wip/fix-speed78 @ 38052f9c1; probes at wip b47418c3d under speed78/). library open: tree rows once, rows built once (lean). finder: search start rebuilds 15 rows (1,465 builds, ~90ms debug) — NOT changed: avoiding it needs a condition around the #8038 non-interactive-while-loading rule.
running: flutter test -j 1 test/library + 4 importers on branch and on ../base (pr-8678), logs /tmp/t_branch.log /tmp/t_base.log
next: counts, analyze/format/ui_lint, merge-tree with open PRs, prbody/speed78-fix
done: prbody/speed78-fix e45c5030c (2027-01-01T14:01:12Z); branch perf/panelopen-0101 @ 38052f9c1
