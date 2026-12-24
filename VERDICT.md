READY
PARTIAL ledgers: FILES.tsv 2 of 47 files read (text_selection_manager.dart yes, combined_book_screen.dart partial) — a new unit continues from lib/book_common/range_edit/text_range_edit.dart (first "no" row); ACTIONS.tsv 7 of 210 handler rows measured (m1-m7).
Branch: perf/reader-click-btn-readerA @ fd68bff32 (2 commits on upstream/dev 8baff6110: test e7a37a7de, fix fd68bff32). Clean merge with dev cd5783445.
PR title: ביצועים: לחיצה על שורה בקורא אינה בונה מחדש את כל השורות — Refs #1692.
Change: TextSelectionManager.exitSelectionMode() notifies only when there was a selection mode or an anchor. lib net +2 lines.
Listener audit (handover item): one listener, CombinedView._onSelectionModeChanged (setState / deferred to pointer up). Everything reset next to the calls (_clearSelectionState, Esc ClearSelectionAction, clear before jump) is a ValueNotifier or read only in handlers (context menu, drag capture, note editor) -> no visible state depended on the empty notification.
Numbers (real app, v44, בראשית, same container, probe 68c650bb3):
| | dev | branch |
| widgets built per line click (normal --count-builds) | 3,250 (5/5 launches) | 1,570-1,605 (3 + 5 previous run) |
| longest frame build, line click warm, normal | 9.5 ms | 4.8 ms |
| longest frame build, line click warm, weak (3x3) | 18.5 ms | 14.7 ms |
| ui_cpu / content, weak | 1,071 / 535 ms | 1,072 / 513 ms (noise) |
| reaction / content, normal warm | 173 / 452 ms | 144 / 467 ms (noise) |
| select drag (shares the code): widgets / content normal | 72-92 / 123 ms | 72-82 / 147 ms (noise 119) |
Times are inside the tool's noise on both profiles; the win is the count (-51% widgets per click) and the frame build. By round24's time rule (>=20% AND >=20 ms on weak) it does not qualify; by #1692 ("every widget not destroyed needlessly") it does — coordinator decides. The ~300 ms of a line click is EnhancedGestureDetector's multi-tap timer: left alone (recorded).
Tests: 2 new tests fail on dev cd5783445 (checked here), pass on branch; whole test/text_book on branch: 338 files, 4,109 pass, 1 skip, 0 fail. analyze/format clean, ui_lint 0 new.
Merge: clean with dev, perf/reader-late-passes-btn-reader2, perf/in-book-search-reader-lines-btn-nav; no open PR >= 7800 touches the 3 files.
Quality (btn.md §0): no case found worse — selection by drag, Shift-click anchor, Esc clear unchanged (anchor/mode set -> notify as before). QA should still try: Shift+click range after a plain click, Esc after a drag selection, copy right after clicking a line.
Data: wip/fix-btn-readerA (run2/: before/after normal + weak TSVs, compare-*.md, chain scripts; readera_test.dart scenario).
