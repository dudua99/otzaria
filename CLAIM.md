claimed: 2026-12-25T09:09:32Z by worker 00-E
task: btn-widgets perf per notes/btn-areas.md section btn-widgets
instructions: WORKER.md + notes/round24.md + notes/btn.md + notes/btn-areas.md (btn-widgets)
progress 2026-12-25T09:10:59Z:
wip: wip/fix-btn-widgets (not yet)
done so far:
- env (Flutter 3.50.1, WPE, Xvfb) ready; probe tool from perf/action-probe-btn f1509e686 in worktree /root/bw (uncommitted), base upstream/dev 33c88bb0f
- running: fetch_real_library.sh --with-index (v44); profile build of examples scenario
- reading lib/widgets (146 files without commentary, 37,115 lines, 469 handler matches) in 3 parts -> FILES.tsv
next: pick top candidates from the read, write a probe scenario through 3 screens, measure before normal/weak
progress 2026-12-25T09:27:43Z:
wip: wip/fix-btn-widgets 6c435a45d (scenario integration_test/action_probe/widgets_test.dart + FILES drafts + candidate lists)
branch: perf/search-field-caret-btn-widgets @ dcd3d47a6 (362b1e037 tests fail on dev: 300->900 key reads, builds 0 expected 2; dcd3d47a6 fix in otzaria_search_field, items_list_view, selection_dialog)
done so far:
- lib/widgets (146 files, 37,115 lines) read fully; utils/models/data/cache/ui_snack NOT read (131 files) -> PARTIAL
- related tests test/widgets/lists test/history test/bookmarks: 497 pass on branch
- no conflict with #8046 (merge-tree clean)
running: /root/sh/probe.sh before normal (lib files reverted to dev in /root/bw, uncommitted) -> /root/w/ap/before-normal.tsv
next: before weak, restore lib (git checkout HEAD -- lib/widgets/...), after normal+weak, compare, write prbody/btn-widgets-fix
heartbeat: 2026-12-25T09:52:56Z running before normal (run 3/5) then before weak; scenario in wip 69d171183; re-run: /root/sh/probe.sh-equivalent = tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/widgets_test.dart --cpu normal --data real --runs 5 --warm 2 --count-builds
heartbeat: 2026-12-25T10:11:30Z before-normal done (wip c65b70696), before-weak run 3/5; next after-normal/after-weak with lib restored (git checkout HEAD -- lib/widgets/...)
heartbeat: 2026-12-25T10:36:40Z before-weak done (wip); after-normal running (run-1: history caret built 1521 vs dev 3851-12176)
heartbeat: 2026-12-25T10:53:48Z after-normal done (history caret max_build 24.1->1.9 ms, rebuilds 3851-12176 -> ~1520); after-weak running
heartbeat: 2026-12-25T11:13:37Z all probe runs done (wip); branch 84b98d644; related tests (272 files) running branch vs base; next: prbody/btn-widgets-fix (PARTIAL)
heartbeat: 2026-12-25T11:31:26Z related tests at file ~160/274 both sides; VERDICT/BODY drafts in wip
done: prbody/btn-widgets-fix 8c6b781a0 (PARTIAL; branch perf/search-field-caret-btn-widgets 84b98d644; weak re-measure needed with fixed scenario in wip/fix-btn-widgets) 2026-12-25T11:45:09Z
