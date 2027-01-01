claim: fix-win8734 2027-01-01T19:23:29Z worker 00-B
instructions: WORKER.md + notes/jan01.md section win8734 (windows-latest tmp/ workflow on fork)
next: read PR bodies 8734 8735 8730 8731 8729, build tmp/win8734 workflow
2027-01-01T19:25:42Z plan: integration-test harnesses driving the real app (app.main) on windows-latest, matrix dev 0f5df3b1c vs PR heads (8735 c2e6bce0fd, 8729 70b19b9bea, 8730 ed751a2604, 8734 89679c9b78); 8731 needs a library (Samuel) -> likely not on Windows. tmp branch tmp/win8734-run*, results tmp/win8734-out-<run>. wip: wip/fix-win8734
next: write integration_test/w8734/*.dart + .github/workflows/tmp_win8734.yml
