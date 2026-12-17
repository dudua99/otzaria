claim fix-7699b
2026-12-17T23:52:21Z worker 00-B: 7699b round 2 per FIX.md + notes/7699b.md + prbody/7699-qa -> prbody/7699b-fix
instructions: FIX.md + notes/7699b.md + prbody/7699-qa:VERDICT.md
wip: wip/fix-7699b (none yet)
next: read notes + QA verdict
2026-12-17T23:57:48Z progress: wip/fix-7699b a7973eb1e = round-1 branch 708de3ab6 + extended test (panel eye / showHiddenColumns / switch one column -> category keeps או"ח). Fails on 708de3ab6 at the panel step.
plan: option א — _replacedCommentators map column->stored original in page_shape_screen; _saveCommentatorConfiguration writes originals for untouched columns; switch/right-pane remove column; reload clears; panel gets replacedCommentators and writes originals for unchanged columns.
next: implement, verify each step fails separately on 708de3ab6, suites page_shape branch vs base
