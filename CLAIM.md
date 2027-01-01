claim: 2027-01-01T21:13:07Z worker 00-B
item: idxwait0101 (perf per FIX.md + notes/jan01.md section idxwait0101)
instructions: FIX.md + notes/jan01.md idxwait0101 + notes/round29.md perf rules
next: read notes, setup
2027-01-01T21:19:41Z progress:
- reading: yield per handled book = onProgress per handled book schedules a frame, next loop yield waits endOfFrame (<=50ms)
- failing test: test/indexing/repository/library_batch_indexing_test.dart 'ספר שכבר נוסף באצווה אינו ממתין לפריים נוסף' (counts pumps)
- setting up: Linux build env (/tmp/w/setup-env.sh), v44 DB download (/tmp/w/lib)
next: confirm test fails on dev, fix = skip the yield for libraryBatches.handled book, real-app measure (full build, instrumented yield time)
