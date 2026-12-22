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
