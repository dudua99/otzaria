claim qa-re8230 by worker 00-B at 2026-12-26T21:23:58Z
instructions: QA.md + notes/re8230.md, fix branch per prbody/re8230-fix VERDICT
next: read prbody/re8230-fix, notes/re8230.md, set up env
2026-12-26T21:28:38Z progress: flutter 3.50.1 at /home/user/sdk; branch perf/unpack-from-parts-size-unpack-v3 @18775936f; diff read; checking tests fail-before (8a6acf494 + test commit 0950c53e1) / pass-after
next: run download_space_test on pre-fix, then related suites branch vs upstream/dev 29ee380c6
2026-12-26T21:34:50Z running: flutter test -j 1 test/empty_library test/library_update test/utils on branch and on upstream/dev 29ee380c6 (worktree /home/user/pre). fail-before verified: 5 new tests in download_space_test fail with both fixes neutralized, pass on branch (98/98 in 4 related files)
done: prbody/re8230-qa 3c5acc05ee0f8bb948015e9c12dfaf058f1f15a6 (2026-12-26T21:49:10Z) READY, no QA commits on the fix branch
