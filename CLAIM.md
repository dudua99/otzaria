claim fix-rem8669
UTC 2026-12-31T23:03:48Z
worker: 00-B
will: fix #8669 per FIX.md + notes/dec31.md section rem8669

progress 2026-12-31T23:08:50Z
wip: wip/fix-rem8669 ef222c944dd6e872d63f202a005ba3e8a49bc581
instructions: FIX.md + notes/dec31.md section rem8669
done so far:
- test c68521cad6 (8 tests; on dev: does not compile; menu-only part fails: no "ללא התראה"), fix ef222c944d: CustomEvent.notificationOff (separate JSON field, written only when true), planner skips, dialog entry "ללא התראה" first, screen/cubit wiring
- 0.9.98.3 (6be9c0acdb) reads notificationMinutes as int?; any int schedules (negative = after event, huge = at event) -> separate field
running: related tests (114 files) branch vs dev: /root/w/rt2.sh
next: counts, analyze/format/ui_lint, merge-tree, prbody/rem8669-fix (shots of the menu if possible)
done: prbody/rem8669-fix c253aa8b1 (branch fix/calendar-no-reminder-8669 @ ef222c944d) 2026-12-31T23:15:40Z
