claimed: 2026-12-21T18:59:56Z worker U10
item: 7966 bug — side-rail search restores first query of session
instructions: FIX.md + notes/7966.md
wip: wip/fix-fix-7966 (none yet)
next: read notes, reproduce on dev
heartbeat: 2026-12-21T19:09:37Z
done so far:
- root cause: lib/search/view/search_dialog.dart — rail "חיפוש" opens SearchDialog() = loadLastTyping() + SearchDefaults session; edit dialog (editTab) never saves last typing (_queryListener returns) nor session mode/distance/options (dispose skips editTab) — since a12a095eb (palmoni5, 7.7.2026)
- plan: on edit SUBMIT (_applyEditToTarget) save last typing + remember session state; keystrokes/cancel unchanged
- tests added to test/search/search_dialog_test.dart group 'Enter על פקד ... (issue #1910)'
next: run failing tests on base, commit test, implement fix
