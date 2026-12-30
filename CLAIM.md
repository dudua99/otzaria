claim: fix-ref8486b
time: 2026-12-30T00:56:24Z
worker: 99-U1
what: second round of ref8486 per notes/new29d.md ref8486b + prbody/ref8486-qa
instructions: FIX.md + notes/new29d.md ref8486b
wip: wip/fix-ref8486b (to be created)
done so far:
- v44 seforim.db downloaded; flutter 3.50.1; harness = fv_harness_test.dart of wip/fix-ref8486-data, queries qa.txt (wip/qa-ref8486) + author set
next: reproduce bad rows, implement (a) + (b) on fix/find-ref-responsa-siman-8486 @ e059f3583
heartbeat: 2026-12-30T01:01:19Z
---
wip: wip/fix-ref8486b 16c5d5ab3
done so far:
- reverted deep reverse-alias of e059; new: getTocEntriesForReference(responsaUnitAlias) tries "סימן" variant (responsaUnitAsSiman) only when _TocBookCache.unitAsSiman (responsa root category AND no own שאלה/תשובה heading = rule a) and planner flag _readsWholeName (rule b)
- subset (1358 queries w/ תשובה|שאלה): chk.py bad=0 vs base; wanted #8486 queries OK
next: same-order dev baseline in /tmp/devwt (bcaafd11b) running; then tests, full run both sets, BODY
heartbeat: 2026-12-30T01:11:56Z
---
wip: wip/fix-ref8486b e112d4b58
done so far:
- full A/B same order (19,764 queries = author 18,702 + qa 1,062): 196 changed, all with תשובה/שאלה, 237 added rows, strict check bad=0 (every added row is in dev's סימן-variant output), chk.py bad=0; QA examples identical to dev
- typing prefixes: no change
next: related suites -j 1, then clean commits on fix/find-ref-responsa-siman-8486 (ff from e059f3583), BODY/VERDICT, data branch
heartbeat: 2026-12-30T01:25:59Z
---
clean commits: ab53d1b66 (test, fails on e059) + 6050520a9 (fix) in local worktree, not pushed yet; data wip/fix-ref8486b-data 5c65282
running: related suites (171 files) -j 1 on branch and on dev (/tmp/w/suite_*.log)
heartbeat: 2026-12-30T01:35:24Z
---
done: prbody/ref8486b-fix 352664c (branch fix/find-ref-responsa-siman-8486 @ 6050520a9)
2026-12-30T01:45:54Z
