claim: fix-speed55
time: 2027-01-01T04:23:12Z
worker: 00-B
what: speed55 perf (page-shape / daf view speed after merges of 30.12 and 01.01), per notes/jan01.md speed55 + round29 perf29 rules + older TABLE.tsv.
instructions: FIX.md + notes/round29.md (perf29) + notes/jan01.md speed43..45, speed55
wip: wip/fix-speed55 (not yet)
progress 2027-01-01T04:27:03Z: worktree /tmp/w/app on upstream/dev 1c6c0fe91, Flutter 3.50.1 ok. Reading merges 29.12-01.01 on lib/tzurat_hadaf (#8577 #8651 #8655 #8647 #8657 #8640). Open PRs #8584/#8682 touch talmud_daf_view.dart + talmud_daf_strategy.dart(8584) -> avoid their hunks.
next: widget counting probe (rebuilds / DbReadWorker / bloc events per page turn) in test/qa_probe/speed55_probe_test.dart, push to wip/fix-speed55.
heartbeat 2027-01-01T04:39:24Z: first flutter test build (rust native assets) running; probe test/qa_probe/speed55_probe_test.dart. Candidate: _refreshPagesProtection (talmud_daf_strategy.dart:589) setState every page turn even when protection unchanged -> whole TalmudDafBookView rebuild.
progress 2027-01-01T04:53:40Z: wip: wip/fix-speed55 513425a1f (1a00c10d7 count test fails on dev [1,1,1] vs [0,1,1]; 513425a1f fix: no setState in _refreshPagesProtection when protection unchanged). Probe (local, /tmp): element rebuilds over 3 page turns 1192 -> 597.
next: related tests branch vs base (test/tzurat_hadaf + importers), analyze, ui_lint, merge-tree vs open PRs, then prbody/speed55-fix with TABLE.tsv.
done: prbody/speed55-fix 62ddbb4 (branch perf/dafview-0101 @ 513425a1f)
