claim qa-btn-reader3
started: 2026-12-24T15:38:16Z
worker: 99-U1
instructions: QA.md + notes/btn-reader3-qa.md + notes/round24.md
will: build perf/reader-rebuilds-btn-reader3-qa (dev + readerA + reader2 + reader3), weak pairs, stale-line checks, prbody/btn-reader3-qa
wip: wip/qa-btn-reader3 844c5bac1 (= perf/reader-rebuilds-btn-reader3-qa, pushed; dev 321f6da86 + readerA 2 + reader2 2 + reader3 2 cherry-picked clean)
done so far:
- combined branch built by cherry-pick, pushed perf/reader-rebuilds-btn-reader3-qa @ 844c5bac1
- probe env + library v44 ready in container; scenario reader3qa_test.dart (scroll gemara/SA, open gemara, line click, right click)
next: profile builds dev (/work/dev) + branch (/work/br), weak interleaved 7+7 on scroll gemara + SA, then stale-line checks
heartbeat: 2026-12-24T15:58:19Z (loop)
