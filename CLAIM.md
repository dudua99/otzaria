claim qa-7727b — worker 00-C
2026-12-18T00:11:17Z claimed: independent QA per QA.md of prbody/7727b-fix (branch fix/nav-rail-tooltip-beside-icon-7727 @ 2b00259a5)
instructions: QA.md + notes/7727.md + prbody/7727b-fix VERDICT + QUEUE TOP line
wip: wip/qa-7727b (none yet)
next: setup flutter, verify test fails on base
2026-12-18T00:19:51Z progress: tests: base dev 5af2c4187 with branch test files 17 pass / 5 fail (nav_rail_item_test + overlap test), branch 22/0. Diff reviewed: Tooltip preferBelow:false + verticalOffset 20, _besideRailPosition removed; HWND clip generic in fork c5aa84dee custom_platform_view.dart (_hostClip collects overlay rects). Note: base worktree needs apt libgtk-3-dev for super_native_extensions build.
running: related suites (tests importing nav_rail_item / main_window_screen + test/widgets/navigation) branch vs base
next: counts, analyze/format/ui_lint, merge-tree vs dev + open PRs, shots check, BODY/VERDICT → prbody/7727b-qa
2026-12-18T00:29:15Z done: prbody/7727b-qa e5d03309a (READY, no QA commits; branch head 2b00259a5)
