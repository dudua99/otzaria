claim: qa-flaky29b
time: 2026-12-29T10:50:47Z
worker: 99-U9
instructions: QA.md + notes/new29b.md (flaky29b) + QUEUE row
plan: independent QA of fix/flaky-tests-5216 @ 27ac62cfd, repeat fixed tests 50x under CPU load
done so far:
- diff reviewed (tests only, 2 files); merge-tree vs upstream/dev 8a2758fb2 clean
next: 50x repetition of both test files under CPU load (stress loops), results to wip/qa-flaky29b
heartbeat: 2026-12-29T11:12:37Z 19/50 branch runs passed under load
heartbeat: 2026-12-29T11:42:07Z
- 50 runs under load on 27ac62cfd: 46/50 (semantic 50/50; page_shape restore test failed 4x: _pumpUntil cap of 100 rounds ~3.5s, first test uses 91-98). Saved wip/qa-flaky29b.
- fix pushed: 0875b1ce4 on fix/flaky-tests-5216 (60s real-time deadline). Proof: worker 4s -> old 8/9, new 9/9.
next: 50 runs under load on 0875b1ce4 (rep.sh in wip/qa-flaky29b), then base comparison, then prbody/flaky29b-qa
heartbeat: 2026-12-29T11:52:17Z fix50 15/15 so far
done: prbody/flaky29b-qa 9b9f32ec8 (READY, branch head 0875b1ce4) 2026-12-29T12:30:49Z
