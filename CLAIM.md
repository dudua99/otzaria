claim fix-7731
worker 00-B, 2026-12-17T22:24:04Z
will do: FIX.md + notes/7731.md (DragPreserving selection in commentary/links/PDF-commentary panels)
instructions: /tmp/FIX.md + notes/7731.md
next: read FIX.md, write failing test
2026-12-17T22:34:56Z progress
wip: wip/fix-7731 86cece0de (note: stray duplicate wip/claim-fix-7731 pushed by mistake — same sha, delete blocked by proxy; ignore)
instructions: FIX.md + notes/7731.md
done so far:
- test commit 86cece0de: shared helper test/test_helpers/selected_text_drag_keeps_selection.dart + 4 new tests (commentary list, links, PDF panel x2) FAIL on dev 796a8aa69 (selection null after press); 27 existing pass
next: replace SelectionArea with DragPreservingSelectionArea in commentary_list_base.dart:2496, links_list_view.dart:1249, pdf_commentary_panel.dart:~1292; run related tests branch+base
