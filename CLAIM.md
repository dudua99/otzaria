claim: 2027-01-01T21:13:07Z worker 00-B
item: idxwait0101 (perf per FIX.md + notes/jan01.md section idxwait0101)
instructions: FIX.md + notes/jan01.md idxwait0101 + notes/round29.md perf rules
next: read notes, setup
2027-01-01T21:19:41Z progress:
- reading: yield per handled book = onProgress per handled book schedules a frame, next loop yield waits endOfFrame (<=50ms)
- failing test: test/indexing/repository/library_batch_indexing_test.dart 'ספר שכבר נוסף באצווה אינו ממתין לפריים נוסף' (counts pumps)
- setting up: Linux build env (/tmp/w/setup-env.sh), v44 DB download (/tmp/w/lib)
next: confirm test fails on dev, fix = skip the yield for libraryBatches.handled book, real-app measure (full build, instrumented yield time)
2027-01-01T21:27:56Z progress: wip: wip/fix-idxwait0101 4ef8efb61 (test e7448300d fails on dev: 22 frames for 20 books; fix 4ef8efb61: 4 frames)
- root cause 5beb7e1cc (#4335) added the per-book yield; batches (3a57c650e) already handled those books
- merge-tree vs 68 open PRs: no new conflict
- running: related tests (46 files) branch+base (/tmp/w/runtests.sh); profile build of /home/user/meas (wip + local instrument IDXW_DEV env toggle)
next: real app: v44 DB, full build, then otzaria_pending_reindex.json with N keys in <root>/index, start with IDXW_DEV=1 and without, read 'IDXW yield' lines
heartbeat: 2027-01-01T21:34:44Z (loop)
heartbeat: 2027-01-01T21:49:46Z (loop)
2027-01-01T22:02:14Z progress:
- tests (46 related files): branch 851 pass / 2 fail, dev 850 pass / 3 fail (new test + same 2 env failures library_index_life_test)
- analyze/format clean, ui_lint 0 new
- real app (Linux profile, v44, full build 1049s): 3000 pending keys (smallest books) -> dev behaviour 117s run (engine 30ms, prep 39ms), fix run < 20s (no slow record)
- running: /tmp/w/allmeasure.sh (dev/fix x visible/minimized, IDXW END lines in /tmp/w/out/app-*.log)
next: collect numbers, push tools to wip, write prbody/idxwait0101-fix
heartbeat: 2027-01-01T22:04:49Z (loop)
done: prbody/idxwait0101-fix a248778 (2027-01-01T22:19:12Z); branch perf/index-wait-0101 @ 4ef8efb61
