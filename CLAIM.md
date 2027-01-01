claim: 2027-01-01T09:26:59Z worker 00-C
item: speed69 perf (notes/jan01.md section speed69)
instructions: WORKER.md + FIX.md + notes/jan01.md speed43-45 rules + notes/round29.md perf29 rules
wip: wip/fix-speed69 (none yet)
next: read older TABLE.tsv (speed* rows about menus/popups), then measure click->first frame on dev
heartbeat: 2027-01-01T09:26:59Z
done so far:
- read speed54 (text reader right-click: nothing to remove) and dialog8480b (merged: reading screen no longer rebuilds on menu/dialog)
- probe test/qa_probe/menu_probe.dart (marks existing elements at start, counts rebuilt-old vs new)
- tab strip context menu (top + side, 12 tabs): 18 old elements rebuilt on open (overlay + region), ~500 new = the menu. Nothing to remove.
- candidate: simple_text_viewer.dart onSecondaryTapDown (~line 4071) setState of 3 fields that no build reads -> measuring
next: probe page-shape column right-click (harness simple_text_viewer_context_menu_test), then daf, PDF, library, TOC
heartbeat: 2027-01-01T09:35:57Z
- WIN 1 pushed (perf/menus-0101 + wip/fix-speed69 @ 49f1bcbcb): test ea0b50be1 (simple_text_viewer_context_menu_test 'לחיצה ימנית אינה בונה מחדש את שורות הטור', 40 -> 0) + fix 49f1bcbcb (simple_text_viewer onSecondaryTapDown setState -> assignments). Probe: right-click page-shape column 843 old elements rebuilt -> 24 (main and commentary column)
- note: a right-click that clears an existing selection still rebuilds (via _handleSelectionChange, _savedSelectedText is read in build) = needed
next: probe daf (talmud_daf_view), PDF (pdf_book_screen), library (library_panel), TOC, reader popups (AppPopupMenuButton in text_book_screen)
heartbeat: 2027-01-01T09:41:23Z
- WIN 2 pushed @ perf/menus-0101: test 47f03c5a8 (daf_selection_host_view_test 'a caret or a wider drag rebuilds no page': caret 2 -> 0, 4 drag moves 8 -> 0; + copy button positive test) + fix (talmud_daf_view _selectionChanged setState only when the own toolbar copy button changes; app path focusKey!=null never)
- daf probe (toolbar path): right click 217 old elements rebuilt (the whole pager incl. toolbar)
next: PDF, library, TOC, popup buttons; then related suites branch vs dev, merge-tree, BODY/TABLE
heartbeat: 2027-01-01T09:45:43Z
