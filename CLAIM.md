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
