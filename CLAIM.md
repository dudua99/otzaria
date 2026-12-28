claim: fix-8312b
time: 2026-12-28T10:57:34Z
worker: 00-W7
what: notes/new28.md section 8312b — calendar daf-yomi + parasha buttons in a fixed footer of the times panel, push to feat/calendar-parasha-link-8227 (PR #8312)
instructions: FIX.md + notes/new28.md section 8312b
wip: wip/fix-8312b (none yet)
next: read calendar_times_panel.dart on the PR branch
update: 2026-12-28T11:11:46Z
wip: wip/fix-8312b 2a48ae33e
done so far:
- failing test test/tools/calendar/widgets/calendar_times_footer_test.dart (3 tests fail on PR head 44132a72a)
- fix in calendar_times_panel.dart (LayoutBuilder: bounded -> Expanded(scroll) + footer; unbounded -> as before), test/tools/calendar 796 pass 12 skip
next: base run, analyze/ui_lint, merge-tree, squash test commits onto PR branch, real shots (notes/linuxshots/SHOTS.md), prbody
heartbeat: 2026-12-28T11:29:27Z (loop, real shots build)
done: prbody/8312b-fix 6a8750dff (branch feat/calendar-parasha-link-8227 @ 035b8f0f2, shots qa-shots/8312b-real @ 85ec9f926) 2026-12-28T11:32:11Z
