claim qa-7961b
worker: 99-U7
started: 2026-12-22T04:57:52Z
instructions: QA.md + notes/7961b.md + prbody/7961b-fix
wip: wip/qa-7961b (none yet)
done so far:
- claimed
next: setup flutter, fetch fix/jump-location-target-7961, fail-on-base
heartbeat: 2026-12-22T05:07:45Z
done so far:
- flutter 3.50.1 at /root/flutter (needs apt libgtk-3-dev for super_native_extensions hook)
- new test jump_target_location_test.dart: branch b5ca84544 8/8 pass
next: fail-on-base (worktrees ../base-dev upstream/dev f25feaa3b, ../base-7261 29622028f), suites, analyze, merge-tree, shots check
heartbeat: 2026-12-22T05:10:24Z
- fail-on-base: new test dev f25feaa3b 2/8, 29622028f 2/8, branch 8/8
- merge-tree qa vs upstream/dev f25feaa3b clean; real shots log (106d8abf0) says final head b5ca84544
running: suites (360 files list = importers of line_scroll_controller/reading_position/text_tab + combined_view/utils/tabs) on ../merged (qa+dev merge, local only) and ../base-dev; logs /tmp/w/suite_*.log (local only)
next: compare counts, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/7961b-qa
heartbeat: 2026-12-22T05:15:36Z
FINDING: PR #7995 was rebased by maintainer ypl onto f25feaa3b + new commit 4f66af08b (_landed = null on real scroll delta). fix branch conflicted with it.
- merged refs/pr/7995 into the branch: commit a03bac30f251865eda4ce71669935fb6463516c3 (pushed to wip/qa-7961b-2; wip/qa-7961b 1a903e09a is BAD — old pubspec.lock, ignore)
- new test + reading_user_input_cancel_test + landed_segment_stays_selected_test pass on the merge
running: suite 360 files on ../merged @ a03bac30f251865eda4ce71669935fb6463516c3, and base-dev f25feaa3b; analyze/format/ui_lint clean on b5ca84544
next: compare suites, push a03bac30f251865eda4ce71669935fb6463516c3 to fix/jump-location-target-7961 (ff), real-app re-check A/C if possible, prbody/7961b-qa
heartbeat: 2026-12-22T05:25:36Z (loop, suites running)
heartbeat: 2026-12-22T05:33:59Z real-app A/C on final head a03bac30f OK (title דף לד./דף עד:); running wheel-scroll probe; suites still running
heartbeat: 2026-12-22T05:40:39Z (loop, suites running)
heartbeat: 2026-12-22T05:55:41Z (loop, suites running)
done: prbody/7961b-qa 82d8689ea (READY; fix branch now a03bac30f; shots qa-shots/7961-real2 1ea8fd424) 2026-12-22T05:56:18Z
heartbeat: 2026-12-22T06:10:43Z (loop, suites running)
heartbeat: 2026-12-22T06:25:46Z (loop, suites running)
heartbeat: 2026-12-22T06:40:48Z (loop, suites running)
heartbeat: 2026-12-22T06:55:50Z (loop, suites running)
