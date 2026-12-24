claim: qa-btn-reader2
time: 2026-12-24T10:53:26Z
worker: 99-U1
instructions: WORKER.md + QA.md + notes/btn-reader2-qa.md + notes/btn-reader2.md + notes/round24.md + notes/btn.md
wip: none yet
next: read notes, check out perf/reader-late-passes-btn-reader2
heartbeat: 2026-12-24T10:55:12Z
wip: none (QA; probe running: bash /root/w/qa.sh = run_action_probe.sh reader2_qa_test.dart base b872addec vs defe206010, normal+weak, 5 launches each)
done so far:
- code review of kept-item closures (step 3): exempt fields read in items only per line (divineNames.spansAt, bodyAnchorLinksAt) or for selected items (_hasCommentaries); joins recomputed per build; menu reads live state; SplitBookNextPartButton outside items. No stale read found.
next: probe numbers; real-data equality harness (step 1); cost of removeWhere (step 7)
