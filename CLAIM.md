claim: qa-mem31
worker: 00-E
time: 2026-12-31T17:44:17Z
what: independent QA of prbody/mem31-fix (perf/memory-3112 @ 61fb40c45)
instructions: QA.md + notes/dec31.md speed31/mem31 + notes/round29.md perf29 rules
next: read fix, reproduce counts
heartbeat: 2026-12-31T17:46:02Z
- code review: restore uses OpenedTab.from copy, window transfer uses fromJson copy -> identity never returns; merge-tree clean vs dev 7c7efc06c
- active_pane_test: dev 19/2 fail, branch 21/21
running: test/tabs test/navigation test/core/windowing branch vs base (/home/user/work/rel.sh)
next: own edge tests (split + reorder/expand/remove other), counts, prbody/mem31-qa
heartbeat: 2026-12-31T17:56:57Z (related suites running, ~2280 tests in)
done: prbody/mem31-qa 28c86fe23 (2026-12-31T18:04:45Z) READY, no new commits
