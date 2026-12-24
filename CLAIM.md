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
heartbeat: 2026-12-24T10:09:56Z
done so far:
- candidate A (isolate grouping) REJECTED: harness on 240 real windows (146 over 80 links): sync 0.08 ms vs isolate 0.55 ms total / 0.58 ms UI block per line change -> < 1 ms, below the 20 ms rule
- probe (normal, 1 launch, warm 2): open panel block 43-111 ms, 7,888 widgets; choose commentator 42-108 ms, 10,775 widgets; all commentators 70-138 ms, 12,758; scroll all 67-173 ms, 7,586; open commentary tab 58-103 ms, 7,647; columns view 156-176 ms, 12,779; tzurat hadaf not offered for ברכות in this data (menu entry missing)
- tool fixes (local): run_action_probe.sh stamp includes untracked scenario+engine content; probe logs built widget types per builds sample; choose commentator uses a visible tile (Onkelos)
next: per-type rebuild breakdown (run4) to find what a commentator toggle rebuilds; then decide candidate B or SCOUT DONE
heartbeat: 2026-12-24T10:13:23Z (loop)
heartbeat: 2026-12-24T10:24:17Z
wip: wip/fix-btn-comm 500212785 (btn-comm-local/ FILES.tsv ACTIONS.tsv scenario)
done so far:
- FILES.tsv 57 files / 34,674 lines (own reading + read-only sweep agent); ACTIONS.tsv 133 handler rows
- tool repairs committed locally on /root/w/tool (perf/action-probe-btn + 2 commits: stamp includes scenario content, per-type build log; choose-commentator fix + commentary_test.dart) - not pushed yet, examples fix to be verified in a run
- matrix running: normal 3 launches -> /root/w/ap/normal.tsv, then weak 2 -> weak.tsv (re-run: bash /root/w/matrix.sh, script content in wip commit message is not needed: run_action_probe.sh --scenario integration_test/action_probe/commentary_test.dart --cpu normal --runs 3 --warm 1 --count-builds)
- verdict so far: SCOUT DONE (no candidate >= 20 ms in files free of open PRs; big ones are in page_shape_screen/simple_text_viewer/commentators_tab_screen, all in others' open PRs)
next: fill measured rows, verify examples fix, push tool commits, write prbody/btn-comm-fix
heartbeat: 2026-12-24T10:28:25Z (loop)
heartbeat: 2026-12-24T10:43:27Z (loop)
done: prbody/btn-comm-fix 6384b6b (SCOUT DONE; tool perf/action-probe-btn e03f5e4f6) 2026-12-24T10:52:50Z
