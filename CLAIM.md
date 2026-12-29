claim: fix-8442 2026-12-29T12:05:19Z
worker: 99-U7
instructions: FIX.md + notes/round29.md section 8442 + notes/8442-input.md
next: setup flutter, history #7634 #6403 #6648, failing widget test
---
2026-12-29T12:18:04Z
wip: wip/fix-8442 bb69255a2
done so far:
- reproduced: test/tabs/reading_screen_text_input_focus_test.dart group 'issue #8442' (plugin ToolTab -> blur -> back to built text tab => focus parked at root on dev)
- root cause 7de8d5af6 (_viewBlurred gate on tab-change focus); fix in lib/tabs/reading_screen.dart (_blurredByPlugin)
next: fail-on-base proof, related suites branch vs base, analyze/format/ui_lint, merge-tree, prbody
done: prbody/8442-fix 5b8d1f9cd (branch fix/ctrl-tab-focus-after-plugin-8442 @ bb69255a2) 2026-12-29T12:38:49Z
