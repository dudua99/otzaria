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
heartbeat: 2026-12-24T11:07:48Z
done so far:
- step 3 code review: no stale exempt-field read in kept items (details in VERDICT draft)
- step 7: per-line comparison on 80 lines with 22 anchored links/line (p90 of SA OC) 2.6-3.6 ms JIT single core; synthetic all-anchored 300/line 32 ms (not real: real max 116 anchored/line)
- writer's test 5/5 on defe206010
- probe base normal 5 launches done (/root/w/ap/r2-base-normal.tsv): open text book 19,469 widgets, open gemara 12,414
next: base weak, branch normal+weak (qa.sh running), then equality dump 200 places (integration_test/action_probe/reader2_dump_test.dart, in /root/w/app untracked) base vs branch
heartbeat: 2026-12-24T11:10:27Z (loop)
heartbeat: 2026-12-24T11:25:29Z (loop)
heartbeat: 2026-12-24T11:40:18Z
done so far:
- probe 5 launches each side normal+weak done (r2-*.tsv): times within noise; line builds בראשית 217->179 (-17%), total widgets 19,469->16,753 (-14%); ברכות no gain (120/150 bimodal both sides)
- merge-tree vs dev 8baff6110 clean; open PRs same as dev; format/analyze clean
next: equality dump 200 places (bash /root/w/dump.sh) running; then prbody/btn-reader2-qa
heartbeat: 2026-12-24T11:40:31Z (loop)
heartbeat: 2026-12-24T11:49:31Z (loop)
heartbeat: 2026-12-24T11:55:33Z (loop)
heartbeat: 2026-12-24T12:10:35Z (loop)
