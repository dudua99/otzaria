claim fix-7733
worker 00-D (routine otzaria worker 00-D)
claimed: 2026-12-17T23:08:26Z UTC
will do: fix #7733 per FIX.md + notes/7733.md; result prbody/7733-fix
instructions: WORKER.md + FIX.md + notes/7733.md

progress 2026-12-17T23:15:17Z:
wip: wip/fix-7733 (test commit)
done so far: reproduced with Rubik: single-line 'שלום world' click left of line → offset 5 (before world), typing gives 'שלום אworld'; last line of multi-line same; twin: right of 'world שלום' → 5 not 0. Lines followed by Enter are already fixed by 7734 branch (offset 10). Root: engine hit-test at the visual edge of an RTL line returns the edge of the LTR run (flutter#196327, filed by palmoni5; app already works around it in selection_fill_text.dart:503).
test: test/widgets/text/rtl_text_field_mixed_line_end_tap_test.dart (6 fail / 3 pass on dev)
next: fix in RtlTextField via TextField.onTap (after the tap placed the caret) + pointer-down position: tap beyond the visual line edge of a line with RTL text → logical line end/start.

progress 2026-12-17T23:21:25Z:
final branch: fix/caret-mixed-direction-line-end-7733 @ e71e9d889 (b53a84c48 test, e71e9d889 fix). new test 10/10 on branch, 6 fail/4 pass on dev; merged with fix/caret-hard-break-end-7734: both test files 21/21.
running: flutter test -j 1 (files in: grep -rlE "RtlTextField|rtl_text_field.dart|rtl_hard_break_workaround" test) on branch + base worktree ../base (+ new test copied)
next: counts, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT → prbody/7733-fix

progress 2026-12-17T23:24:53Z:
final branch: fix/caret-mixed-line-edge-tap-7733 @ 65e744e50 (dac3fc8c5 test, 65e744e50 fix). (fix/caret-mixed-direction-line-end-7733 @ e71e9d889 is an abandoned earlier version using TextField.onTap — conflicted with our PR #7534; ignore it.)
new test 14/14 branch, 10 fail/4 pass dev; merged with 7734 branch: 25/25. merge-tree vs 67 open PRs: no new conflict.
running: related suites (49 files) branch+base
2026-12-17T23:35:01Z done: prbody/7733-fix (READY; branch fix/caret-mixed-line-edge-tap-7733 @ 2596478f3)
