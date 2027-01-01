claim: fix-win8734 2027-01-01T19:23:29Z worker 00-B
instructions: WORKER.md + notes/jan01.md section win8734 (windows-latest tmp/ workflow on fork)
next: read PR bodies 8734 8735 8730 8731 8729, build tmp/win8734 workflow
2027-01-01T19:25:42Z plan: integration-test harnesses driving the real app (app.main) on windows-latest, matrix dev 0f5df3b1c vs PR heads (8735 c2e6bce0fd, 8729 70b19b9bea, 8730 ed751a2604, 8734 89679c9b78); 8731 needs a library (Samuel) -> likely not on Windows. tmp branch tmp/win8734-run*, results tmp/win8734-out-<run>. wip: wip/fix-win8734
next: write integration_test/w8734/*.dart + .github/workflows/tmp_win8734.yml
2027-01-01T19:37:00Z progress: wip: wip/fix-win8734 ef283cf69 (integration_test/w8734/*, tool/w8734, .github/workflows/tmp_win8734.yml). run1 = actions run 53188901311 on tmp/win8734-run1 (8 jobs: pr x {dev, dev+pr}); results -> tmp/win8734-out-53188901311-<pr>-<side>.
next: read out branches; fix harness if needed (run2); 8731 needs a library; then prbody/win8734-fix
heartbeat: 2027-01-01T19:52:04Z (loop, waiting on actions run 53188901311)
2027-01-01T19:58:21Z progress: run1 53188901311 done, all 8 harnesses finished ok.
- 8734 (dev+PR, Windows, 2 real windows): disable -> one warning listing both tabs, both closed; delete -> one dialog listing both tabs, both closed. dev: no warning, tabs stay with "מושבת".
- 8735: PR shows "לא נמצאה ספרייה" in search/tikkun/shamor/gematria, errors.txt empty; dev shows the 4 errors.
- 8729: PR: words do not move the date; numeric controls same as dev. toast not caught (3s overlay) -> run2.
- 8730: dev bug seen at B->A->B (source tab relabeled B); PR keeps A. run2 logs live history.
run2 = 53191450301 (tmp/win8734-run2, wip 1758f7f18, 8730+8729 only). 8731 not run (needs library).
next: read run2 outputs, write prbody/win8734-fix (BODY+VERDICT+TABLE), list tmp branches to delete
heartbeat: 2027-01-01T20:07:07Z (loop, waiting on actions run 53188901311)
2027-01-01T20:20:47Z done: prbody/win8734-fix ebf0ab2
