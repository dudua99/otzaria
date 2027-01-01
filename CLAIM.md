claim: speed71 by worker 00-D at 2027-01-01T10:38:25Z
instructions: WORKER.md + FIX.md + notes/jan01.md speed71 + notes/round29.md perf29
plan: daf view page change with commentaries open: count work, remove only real waste
next: read notes/jan01.md section speed71
2027-01-01T10:42:45Z heartbeat
wip: wip/fix-speed71 (not yet)
base: 19862762c7 (head of #8678 perf/round-0101), branch perf/dafpage-0101
done so far: read speed55/speeddaf31/perf30-shape tables; candidate: _visiblePages -> _refreshCommentary setState rebuilds the whole TalmudDafBookView on every page turn when the pane is open in page scope (_commentaryLinks is only used in segment scope)
next: probe test (pane open, 3 turns, rebuild counts) in test/zz_local
2027-01-01T10:48:39Z heartbeat
wip: wip/fix-speed71 998e6f9 (probe/speed71_probe_test.dart -> test/zz_local/, TSV counts)
done so far: probe counts 3 page turns: pane closed 747, pane open 2656; without talmud_daf_strategy.dart:545 (_refreshCommentary in page scope) 819. Open PR #8606 (Y-PLONI) rewrites exactly these lines (DafCommentaryScope.showPageLines + ListenableBuilder in DafCommentaryContent) -> covered, held.
next: write prbody/speed71-fix (NOT READY, covered by #8606) + TABLE.tsv
2027-01-01T10:49:23Z done: prbody/speed71-fix a190106 (NOT READY / SCOUT DONE: covered by #8606)
