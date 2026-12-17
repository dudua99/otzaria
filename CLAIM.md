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
