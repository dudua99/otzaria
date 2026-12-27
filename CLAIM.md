claimed: 2026-12-27T05:26:53Z by worker 00-C
will do: fix 8142b per FIX.md + notes/ms27.md section 8142b

update 2026-12-27T05:37:22Z
wip: wip/fix-8142b 2971d2bff
instructions: FIX.md + notes/ms27.md section 8142b
done so far:
- failing tests in test/history/history_place_routing_test.dart (2 new, fail on dev 5d32e38bf)
- fix: TabsBloc._singleTabMatches with matchHistorySlot and a different slot -> focus when the open tab shows the same place (_showsSamePlace: same PDF page, text same line or line in visibleLines)
next: related test suites branch vs base, analyze/format/ui_lint, conflicts, prbody
heartbeat: 2026-12-27T05:52:57Z (loop)

update 2026-12-27T05:58:20Z
final branch: fix/history-same-place-focus-8142 @ f2c003997 (pushed)
running: related suites (319 files from /tmp list: grep OpenOrFocusTab|TabsBloc( in test + test/history test/tabs test/bookmarks test/workspaces), branch vs base, json reporter
next: finish counts -> prbody/8142b-fix (BODY drafted)
heartbeat: 2026-12-27T06:07:59Z (loop)
heartbeat: 2026-12-27T06:23:02Z (loop)

done: prbody/8142b-fix 860d13031 (2026-12-27T06:31:32Z)
