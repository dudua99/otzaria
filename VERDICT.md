READY
btn-click300 — theme (a) library only: perf/first-click-now-btn-click300 @ f085b0eda (2 commits over upstream/dev 8baff6110). Theme (b) search NOT done (see below).
PR title: ביצועים: לחיצה אחת על כרטיס בספרייה בוחרת מיד, בלי לחכות ללחיצה כפולה
Needs a design yes (question at the end of BODY): during a double click the card is highlighted in the preview between the clicks.
Number: the wait is a timer (kDoubleTapTimeout 300 ms) — btn-library A/B on the real app (v44, 3 launches each): folder click content 494 -> 139 ms warm, 480 -> 162 cold. Not re-measured with the probe in this run (the change removes exactly that recognizer; QA should run the probe 'folder single click' + 'book single click' + 'open by double click', normal+weak, 3+ launches).
Dangers (notes/btn-click300.md):
1 layout move: library only uses the wrapper when the preview pane is visible (folders: onDoubleTap null otherwise; books: with the pane off the first click opens and the second does nothing). The pane is always there → no move. OK.
2 toggle: library selection is not a toggle (SelectCategoryForPreview / _showBookPreview are idempotent). OK.
3 twice: test 'לחיצה משולשת על ספר: בחירה אחת ופתיחה אחת' (open called(1)); 'לחיצה כפולה על תיקייה נכנסת אליה'; existing 'לחיצה כפולה על הכותרת פותחת את הספר בקורא' called(1). Order: select, then open.
4 slow double: test 'שתי לחיצות איטיות הן שתי בחירות, בלי פתיחה'.
5 preview load on a double click: a double click now starts the book preview (as any single click does) before opening — NOT measured; QA: probe 'open by double click' before/after.
6 telemetry: the library sends no SearchFeedback events. N/A.
7 focus/keyboard: Enter via CallbackShortcuts and focus-preview (onFocused gets the raw onTap) unchanged; keyboard activation of the card = single click (no _up). Existing F2/Tab/Enter tests pass.
8 touch scroll: a scroll rejects the card's tap recognizer → no onTap → no selection (FirstTapNow reacts only to the card's own onTap).
Links in the card: a link tap never reaches the card's onTap → never counted as a first/second click (existing tests 'לחיצות סמוכות על הכותרת והמחבר', 'לחיצה כפולה על קישור מחבר אינה פותחת את הספר' pass).
Tests: new group dev 3 fail / branch 6 pass. 59 related files: branch 1242 pass 1 skip 0 fail; dev 1239 pass 1 skip 3 fail (the new ones). analyze/format clean, ui_lint 0 new. Clean merge with dev and #8046.
Net lib: +95 (new 84-line widget incl. doc). After #8046 merges, grid_items.dart's onBookDoubleTap/_BookCardDoubleTapRecognizer/linkPointer (~35 lines) are unused and can be deleted — not done now because those lines are in #8046's hunks.
Next (not in this branch): list rows (library_browser _buildLibraryListRowBase, #8046 hunks) after #8046; search lists (tantivy 1554-1576/1799-1806, external 856-862, semantic 980-985): need a "wait like today" mode when the pane is closed or the card is the previewed one (togglePreview closes it), and _openResultLocation must cancel an in-flight preview (resolveBookForIndexedPath + _arrowNavFocusNode.requestFocus after open), and semantic SearchFeedbackOpenVia.preview must not be sent for a click that became a double.
