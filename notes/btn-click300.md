# btn-click300 — every single click on a search result or a library card waits 300 ms (24.12, coordinator)

Found by btn-library (`git show origin/prbody/btn-library-fix:VERDICT.md`; folder click 494 → 139 ms without the double-tap recognizer, sel-base.tsv /
sel-nodt.tsv). It is a TIMER (kDoubleTapTimeout): the same on a strong and on a weak computer. Cause: a widget with both `onTap` and `onDoubleTap`
(InkWell / GestureDetector) lets the tap win only after no second tap came. The owner asked that a click answers at once.
Rules: notes/round24.md, notes/btn.md (section 0 QUALITY FIRST!).

## The places (dev b872addec)
| place | first click | second click |
|---|---|---|
| lib/search/view/tantivy_search_results.dart:1554-1576 | `_togglePreview` | open in the reader |
| same file 1799-1806 (grouped siblings) | preview | open |
| lib/search/view/external_search_results_section.dart:856-862 | `_togglePreview` | open |
| lib/semantic_search/view/widgets/semantic_result_card.dart:86-87, semantic_search_results_screen.dart:980-985 | `_togglePreviewOf` | open |
| lib/library/view/library_browser.dart:2473 (folder, grid), 2458-2459 → 2934-2935 (folder, list), 3207-3222 (book, list) | select for preview | enter / open |
| lib/library/view/grid_items.dart:524-541 (book, grid) | select for preview | open |
Not candidates: the title bar / drag area, split pane divider, category_preview_panel:54/121, book_preview_panel:797 when there is no `onTap` beside the
double tap. commentary_content.dart:184, combined_book_screen 3407, simple_text_viewer 3946 use EnhancedGestureDetector (its single tap waits too,
because a tap opens commentary under the text and MOVES it; leave the reader alone, only write what it costs).
#8046 (open) changes these files in other lines (library_browser 2895-2904 and 2933-2940, external 862-869, grid_items 496-505 and 564+,
semantic_result_card 87-94, tantivy 1747): the patch must merge with it — prove with `git merge-tree` against refs/pull/8046/head.

## The change
The first click acts at once; a second click on the same card within kDoubleTapTimeout opens. One small shared widget/recognizer used by all places
(keep InkWell's ripple, focus, keyboard, semantics; mouse, touch and pen; Ctrl/Shift selection in the library through `_BookPointerActivation`;
a tap on a link inside the card as in `_BookCardDoubleTapRecognizer`). Look at the history first: f1caabb925, a54edafdf, a3018c3203, 831985b4b9.

## ‼ The dangers — each one must be tested, one failure = NOT READY
1. **The first click moves the card.** In search the preview pane may be CLOSED before the first click: it opens, the list becomes narrower, cards
   change height, and the second click falls on another card or on the pane. Then a double click opens the wrong result or nothing. So: act at
   once ONLY when the first click does not change the layout (pane already open and showing another result; library: the pane is always there when
   `previewVisible`). When the pane is closed: behave exactly as today (wait), or prove that the second click of a double click is still credited to
   the first card although the layout moved (the pointer position decides, not the widget under it) and nothing else reacts to it.
2. **Toggle.** `_togglePreview` on the card that is already previewed CLOSES the pane. A double click on it today opens the book and leaves the
   preview; with an immediate first click the pane would close first → for the already previewed card keep today's behaviour (wait).
3. **Twice.** Two clicks = select once + open once; never open twice, never select after open (order: select, then open), triple click = open once.
4. A slow double click (300-500 ms) works as today: two single clicks.
5. Double click on a card while the first preview is still loading: opening must cancel/ignore the preview load without an error and without the
   preview stealing the focus afterwards. Look at what the preview load costs (DB read on the worker): a double click now starts one that today
   does not start. Measure: open by double click before/after, it must not get slower by more than the noise.
6. Search feedback/telemetry events (SearchFeedbackOpenVia, preview events) for a double click: today only "open" is sent. If the immediate first click
   sends a "preview" event too, the statistics change → do not send it for a click that became a double click, or delay only that event.
7. Search history/"seen" marks, scroll position, focus and keyboard (Enter opens, arrows select) — unchanged.
8. Touch devices: a tap that starts a scroll must not select.
Write for each danger: test name + result.

## Deliver
Two themes in one branch `perf/first-click-now-btn-click300`, commits apart: (a) library, (b) search (three lists). If one of them can not be done
safely, deliver the other. Widget tests without pumping 300 ms (fail on dev, pass after); before/after numbers with the action probe (click → preview
content), normal and weak, 3+ launches. BODY.md: say plainly the only visible difference (during a double click the card is marked for the moment
between the clicks, as in Windows Explorer), and end with one question to the maintainers if it is accepted. `Refs #1692`.
Result prbody/btn-click300-fix. Afterwards independent QA.

## HANDOVER of the interrupted run (17:26, 24.12) — start here
2026-12-24T15:26:20Z interrupted: time budget (3 h) of worker 99-U9. Takeover welcome.
wip: wip/qa2-btn-click300 @ 4e28a19ad — code commits to cherry-pick: c6d66a4b1 f445797df 2e4bea2d9 631751877 (all on 555e568ae). 5eed892cb (+ its removal 4e28a19ad) holds qa2-btn-click300/: fixed xdo300_test.dart (guard: the 'moved' check threw 'No element' once the reader replaced the library), xdo300.sh, run.sh, results.
done so far (new since the previous entry):
 - point 5, NORMAL: 50 real X double clicks (xdotool, gaps 60-280 ms, book card 'בראשית', preview on): branch 631751877 50/50 opened (one tab each, card never moved); dev cd5783445 50/50. Files qa2-btn-click300/xdo-*-normal.results.
next:
 1. WEAK (the coordinator's target, >=200 dev vs branch): this container cannot launch --cpu weak (app exits after 2 s in both builds) — run it in a container where weak works (wip/qa-btn-click300 xdo_run.sh used weak). Also >=50 more normal + folder card (not done).
 2. If branch >= dev on weak: cherry-pick the 4 code commits onto perf/first-click-now-btn-click300, plain push; prbody/btn-click300-qa2 with VERDICT + BODY (start from prbody/btn-click300-qa:BODY.md; replace the double-click numbers; add: the second click is decided by event time stamps like Flutter's recognizer; a bounce < 40 ms is one click; tolerance 300 ms + the first click's own work (Windows stamps events when handled) → on a slow computer a second click on the same card slightly after 300 ms also opens it, never a click on another card; tests: first_tap_now_test 9/9 (3 new fail on 555e568ae), 45 related files 1,161/1 skip/0 fail vs 1,158/1/3).
 3. Then rebase perf/first-click-now-search-btn-click300b (btn-click300b, 7ee4e877e) on it.
Work order for the next run: only the weak double clicks (200 dev + 200 branch, real xdotool), then the push and prbody/btn-click300-qa2. If --cpu weak exits after 2 s, try: a fresh container run of the harness with the same script as wip/qa-btn-click300 xdo_run.sh; if it still fails after two tries, use cpulimit/taskset one core + nice load instead and say so.
