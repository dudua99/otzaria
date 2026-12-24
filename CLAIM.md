claim qa-p24-reader
started: 2026-12-24T05:46:27Z
by: worker 99-U1
instructions: QA.md + notes/round24.md + notes/p24-reader.md + prbody/p24-reader-fix
next: read prbody, verify numbers
heartbeat 2026-12-24T05:48:17Z: fail-on-base OK (dev 21/21 reads, branch 0/0). running test/text_book on branch (/tmp/w7939 @ce11624c3) and dev (ce68e5272) via flutter test -j 2 test/text_book; downloading v44 DB to rerun PROBE.md. next: probe numbers, merge-tree vs open PRs, verdict
heartbeat 2026-12-24T05:52:47Z: real DB v44 probe reproduced: Ruth scroll range 598->0, tab x5 15->0, open range 6->2; Genesis@1180 scroll 336-345 -> 0, tab 15->0; emits equal. waiting test/text_book suites.
done: prbody/p24-reader-qa 66e1d07 (2026-12-24T06:05:43Z)
