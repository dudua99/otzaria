claim fix-7666 by worker 00-D (started 2026-12-17T12:3xZ)
instructions: FIX.md + notes/7666.md
wip: wip/fix-7666 0932e9d3d
done so far:
- reproduced: Flutter SelectionUtils.adjustDragOffset maps a point level with a line but beside the text to the paragraph start/end (LTR-biased: RTL left-of-text -> paragraph start). Narrow panel: padding 16px so the pointer leaves the text quickly.
- failing tests committed 0932e9d3d: simple_text_viewer_test 'issue #7666' (mouse+stylus) + selection_drag_beside_line_test (rtl+ltr)
next: fix in lib/text_book/view/selection/drag_preserving_selection.dart (_DeferredSelectable: clamp SelectionEdgeUpdateEvent x into the text row of the RenderParagraph at that y), suites, shots
heartbeat: 2026-12-17T12:37:36Z
