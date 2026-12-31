time: 2026-12-31T21:13:19Z
worker: 00-B
what: speed37 perf (PDF: open, page turn, side list, commentary at side; one core)
instructions: notes/dec31.md speed37 + speed31, notes/round29.md perf29 rules, FIX.md
wip: wip/fix-speed37 (not yet)
next: read rules, older TABLE.tsv, plan measurement
heartbeat: 2026-12-31T21:24:57Z
wip: wip/fix-speed37 ab1bcf25d (branch perf/pdf-3112 from upstream/dev b4d907044)
done so far: older reports read (speed32a: open/scroll/zoom/thumbnails no waste; speed31: reading; btn-pdfui ACTIONS p7-p10 left open). p7 left pane tab switch: count test 7c3d5da50 (3 screen builds on dev) + fix ab1bcf25d (ListenableBuilder on the tab controller for ThumbnailsView) -> 0; pdf_restored_search_pane_test 19/19.
next: measure cost of p7 (rebuilt elements/time) dev vs branch; then p9 commentary panel setState x2 per page turn with empty query (_applySearchState, pdf_commentary_panel.dart:1038); related tests branch vs dev
