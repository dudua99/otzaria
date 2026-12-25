claim: qa-btn-launch2
time: 2026-12-25T10:12:51Z
worker: 00-A
instructions: QA.md + notes/round24.md + notes/btn.md, prbody/btn-launch2-fix VERDICT (perf/title-settings-click-btn-launch2 @ bc6970359)
wip: wip/qa-btn-launch2 (none yet)
done so far: -
next: read QA.md, round24.md, btn.md; fail-on-base; related tests; measurement re-check
progress 2026-12-25T10:15:52Z: env ready (native Linux build env + v44 db in this container). fail-on-base confirmed: new test fails on dev 8e3de824c (expect pressed==1, line 1119), passes on branch. Running related tests (12 files importing custom_title_bar/app_drag_to_move_area) branch vs base. Open quality question: a quick DOUBLE click on the button: dev = maximize window, branch = dialog opens (twice? title bar above dialog barrier?) -> checking in the real app with xdotool.
next: real-app double-click check, analyze/format/ui_lint, merge-tree vs open PRs, prbody/btn-launch2-qa
progress 2026-12-25T10:24:47Z: related tests branch +531 -0, dev 8e3de824c +530 -0; analyze/format/ui_lint clean; merge-tree clean vs dev and vs open PRs touching the file (#8095 #8156 #8221). real-app click harness integration_test/qa_launch2_test.dart (local) running on dev; first run's finder was wrong (fixed). next: dev+branch real runs, then prbody
progress 2026-12-25T10:35:32Z: the button toggles the in-window reading-settings panel (main_window_screen.dart:2271), not a dialog; harness fixed to read CustomTitleBar.isReadingSettingsPanelOpen. dev run going.
done: prbody/btn-launch2-qa 2528caeb3a4f8d273ce30eb192925d670e326a2d 2026-12-25T10:43:27Z
