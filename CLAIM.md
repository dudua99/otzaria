claim: qa-flaky29b
time: 2026-12-29T10:50:47Z
worker: 99-U9
instructions: QA.md + notes/new29b.md (flaky29b) + QUEUE row
plan: independent QA of fix/flaky-tests-5216 @ 27ac62cfd, repeat fixed tests 50x under CPU load
done so far:
- diff reviewed (tests only, 2 files); merge-tree vs upstream/dev 8a2758fb2 clean
next: 50x repetition of both test files under CPU load (stress loops), results to wip/qa-flaky29b
heartbeat: 2026-12-29T11:12:37Z 19/50 branch runs passed under load
