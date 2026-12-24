NOT READY
MAINTAINER DECISION: with the library preview pane on (the default), every SINGLE click on a folder/book waits Flutter's double-tap timeout (300 ms) before it is selected — measured 494 → 139 ms content (−356 ms, 3 launches × 4 samples each side) when the double-tap recognizer is removed. Fix = select on the first click at once and open on the second; the only visible difference: during a double click the folder/book is highlighted in the preview for the moment between the two clicks (Explorer behaviour). Needs a yes from design (Nathaniel-260) / Y-PLONI, and the book + list-row parts are hunks of #8046. LEDGER PARTIAL: 6 actions measured, ~140 handler lines of the area not yet (ACTIONS.tsv row REST) — a next unit should continue from wip/fix-btn-library.

No branch, nothing changed in lib/. Measurement-only local edit (never committed): library_browser.dart:2474 `onDoubleTap: null`.

Area: lib/library, empty_library, external_catalog, attached_libraries, user_content_import, book_aliases, library_update (125 .dart files, 46,941 lines; FILES.tsv says honestly which parts were read).

Measured (action probe perf/action-probe-btn @ 7bdcdab4a, scenario library_test.dart in this branch, real library v44 + index, normal = 4 cores, weak = 40% of one core; no GPU):
| action | normal warm reaction / content / ui_block ms | weak warm reaction / content / ui_block ms | widgets built |
|---|---|---|---|
| library open from an open book | 94 / 586 / 47 | 1889 / 2589 / 269 | 3,179 |
| folder single click (preview on) | 118 / 494 / 33 | 1906 / 1906 / 85 | 1,513 |
| 'פתח תיקייה' | 109 / 512 / 42 | 2279 / 2279 / 108 | 4,032 |
| home button | 117 / 117 / 83 | 1891 / 1891 / 197 | 6,114 |
| filter typing 'משנה ברורה' (250 ms debounce by design) | 160 / ~530-640 / 53 | 2081 / 2081 / 186 | - |
| book single click | 120 / - / 27 | 2195 / - / 222 | - |

A/B of the folder click (sel-base.tsv vs sel-nodt.tsv, 3 launches each, cold + 3 warm):
| | dev | without the double-tap recognizer |
|---|---|---|
| content ms, warm median | 494 | 139 (−356) |
| content ms, cold median | 480 | 162 (−318) |
| frames until quiet | 11 | 6 |
| UI block ms | 33 | 27 (noise) |
The 300 ms are a timer (kDoubleTapTimeout), the same on every machine, with or without GPU: on a real PC the click goes from ~320 ms to ~20 ms.

Where (code, dev b872addec):
- folders, grid: library_browser.dart:2473 `GestureDetector(onDoubleTap: …)` around CategoryGridItem (not in any open PR hunk). Added by a54edafdf (palmoni5, 16.9, #1173 "לחיצה אחת מסמנת, כפולה נכנסת"); the code comment there already says the double tap delays the single click.
- books: grid_items.dart:524-548 `_BookCardDoubleTapRecognizer` (831985b4b) — hunk of #8046.
- list mode rows: library_browser.dart:2435-2460 and `_buildLibraryListRowBase` ~2930-2990 — hunks of #8046.
Proposed fix (not written): a small wrapper that lets the tile's own onTap fire at once and detects the second tap itself (Listener on pointer up: same pointer kind, ≤ kDoubleTapTimeout, ≤ kDoubleTapSlop, ≥ kDoubleTapMinTime), calling open in a microtask so select runs first; used by all three places. Test: a widget test that counts SelectCategoryForPreview/NavigateToCategory after tester.tap (no pump of 300 ms) — fails on dev, passes after. One wrapper instead of three recognizers → about zero net lines.

Rejected / fine (numbers above): library open, 'פתח תיקייה' and filter typing reach content after ~5 frames of software drawing (≈100 ms each here) with no async step in their chains (_openCategory is sync; the filter debounce of 250 ms is deliberate, ed841a929; the book-name query runs in a worker with a reused catalog).

(weak: reaction/content are dominated by software drawing on 40% of one core; the double-tap wait is inside them too — on weak the folder click shows content in the first frame at ~1.9 s because a single llvmpipe frame takes longer than the 300 ms timer.)
