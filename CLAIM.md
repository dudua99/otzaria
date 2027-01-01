claim: speed76
time: 2027-01-01T12:23:07Z
worker: 00-B
what: perf speed76 per notes/jan01.md section speed76 (results list paging/open/back)
instructions: FIX.md + notes/round29.md perf rules + notes/jan01.md speed76
wip: wip/fix-speed76 (not pushed yet)
base: pr-8678 head 0b92e019e (upstream pull/8678/head); branch perf/results2-0101 (perf/results-0101 is taken by speed49)
done so far:
- read older tables: speed49, speed65, p24-search settled scroll, open result, back to tab, chunk streaming (cache only, rejected)
- candidate: tantivy_search_results.dart BlocListener (~1176) calls _queueParashaLabels on every fire, also count-progress / isLoading flips with SAME results -> cancels + restarts in-flight parasha label DB read
next: count test in test/search/tantivy_search_results_parasha_test.dart, then gate _queueParashaLabels on results identity (_previewResultsState)
heartbeat: 2027-01-01T12:30:05Z
done so far (2):
- wip/fix-speed76: db83e17f5 (count test, fails on base: [[152,153],[152,153]]), d0c59e305 (fix, test passes, parasha file 19/19)
running: flutter test -j 1 test/search on branch then on base (worktree ../base at pr-8678)
next: counts to VERDICT, analyze/format/ui_lint, merge-tree vs open PRs, TABLE.tsv, prbody/speed76-fix
heartbeat: 2027-01-01T12:35:09Z
heartbeat: 2027-01-01T12:50:09Z (loop, test/search suite running: /tmp/runsuite.sh)
done: prbody/speed76-fix a7aba91e6 (branch perf/results2-0101 @ d0c59e305) 2027-01-01T13:02:12Z
