claim: fix-7878
worker: U10
started: 2026-12-21T11:33:07Z
instructions: FIX.md + notes/7878.md + notes/in/7878.md
wip: wip/fix-7878 (none yet)
next: read notes, write failing tests
wip: wip/fix-7878 ef7d82eaf807353df95d6ce0c000d220cfc466a9
done so far:
- failing tests committed (test/update/update_dialog_keyboard_scroll_test.dart + new test in test/settings/changelog_dialog_scroll_paint_test.dart), fail on dev a1ec75174
- env: flutter 3.50.1 at /root/flutter; needs apt libgtk-3-dev for super_native_extensions native asset
next: shared opt-in on AppDialogFrame/AppDialog (Focus wrapper scrolls first vertical Scrollable of body on Up/Down/PgUp/PgDn/Home/End), use in changelog + hebrewDefaultDialog
heartbeat: 2026-12-21T11:43:32Z
wip: wip/fix-7878 597ee4b10
done so far:
- fix commit 597ee4b10 (DialogBodyKeyboardScroll + AppDialogFrame/AppDialog.scrollBodyWithKeys, used by changelog + hebrewDefaultDialog); new tests pass
next: related tests branch vs base (running: flutter test -j 1 <dialog/settings/update/design_system tests>), ui_lint, merge-tree vs open PRs, BODY/VERDICT
heartbeat: 2026-12-21T11:45:35Z
heartbeat: 2026-12-21T12:05:35Z — branch related suite 2972/0/2 skip; base suite running (/tmp/base.log)
done: prbody/7878-fix a5b20f9af18c6cb903bb0f1140b0a828fac61bea (branch fix/readonly-dialog-arrow-scroll-7878 @ 597ee4b10) 2026-12-21T12:13:21Z
