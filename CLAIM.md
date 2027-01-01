claim: speed71 by worker 00-D at 2027-01-01T10:38:25Z
instructions: WORKER.md + FIX.md + notes/jan01.md speed71 + notes/round29.md perf29
plan: daf view page change with commentaries open: count work, remove only real waste
next: read notes/jan01.md section speed71
2027-01-01T10:42:45Z heartbeat
wip: wip/fix-speed71 (not yet)
base: 19862762c7 (head of #8678 perf/round-0101), branch perf/dafpage-0101
done so far: read speed55/speeddaf31/perf30-shape tables; candidate: _visiblePages -> _refreshCommentary setState rebuilds the whole TalmudDafBookView on every page turn when the pane is open in page scope (_commentaryLinks is only used in segment scope)
next: probe test (pane open, 3 turns, rebuild counts) in test/zz_local
