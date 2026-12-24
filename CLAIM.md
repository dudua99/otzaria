claim: fix-btn-comm
time: 2026-12-24T09:31:17Z
worker: 99-U1
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-comm) + prbody/btn-harness-fix
wip: none yet
next: read notes, set up flutter, run harness on reader area
wip: wip/fix-btn-comm (not yet)
heartbeat: 2026-12-24T09:32:38Z
done so far:
- worktree from upstream/dev b872addec, probe files from origin/perf/action-probe-btn copied uncommitted
- env setup / flutter 3.50.1 / fetch_real_library --with-index running in background
- reading: target_line_links_service.dart, panel_anchor_links.dart (each panel item prefetches its own target-line links: N queries per line change)
next: ledgers FILES.tsv/ACTIONS.tsv; probe scenario for commentary actions (open panel, line change, choose commentator fix)
heartbeat: 2026-12-24T09:43:18Z
wip: wip/fix-btn-comm 81561cd28 (btn-comm-local/: probe scenario commentary_test.dart + harness btn_comm_group_bench_test.dart)
done so far:
- probe works with integration_test/action_probe/commentary_test.dart (6 actions); validation run normal (/root/w/ap/base-try.tsv)
- candidate A: CommentaryService.groupConsecutiveLinksAsync hops to Isolate.run above 80 links (palmoni5 4bf6c1198). Panel input with all commentators: Bereshit 8-line window median 310 links (98% of windows >80), SA OC 175 (96%). Every Link copied to/from the isolate per line change.
next: harness sync vs isolate (weak = taskset -c 0 + cpulimit 40), then probe baseline 5 runs normal+weak
heartbeat: 2026-12-24T09:58:20Z (loop)
