# btn-click300 qa — library, independent QA + two required corrections (24.12, coordinator)

Branch `perf/first-click-now-btn-click300` @ f085b0eda, prbody/btn-click300-fix, dangers: notes/btn-click300.md. NOT by the session that wrote it.
I read the code. Do these two corrections first (own commit, tests that fail before):
1. **Preview pane off → exactly today's behaviour.** Now the first click opens the book at once and the second click of a habitual double click falls
   on the reader that has just appeared (a line, a toolbar button, a link). Today the double click opens once and nothing is left over. So: use
   `FirstTapNow` only when `_isPreviewPanelVisible(settingsState)`; otherwise pass today's `onBookDoubleTap` (that also keeps
   `_BookCardDoubleTapRecognizer` in use, no dead code) and `onBookClickCallback` as today. Ctrl/Shift selection with the pane off: as today too.
2. **Bouncing mouse button.** Flutter's DoubleTapGestureRecognizer does not count two clicks closer than `kDoubleTapMinTime` (40 ms) as a double click.
   Keep that: a second up less than 40 ms after the first (event time stamps) is not a double click.
Then the QA itself (notes/btn.md section 0 — look for one worse case):
- Ctrl/Shift with the pane on: today a fast Ctrl+double click changes nothing; now it toggles twice (net the same) and Shift extends the range. Is the
  final selection the same in all combinations (first book, already checked, range, mixed)? If not → the second click in a selection gesture does what
  it does today.
- A double click on a book whose first click starts loading the preview: probe "open by double click" before/after, normal and weak, ≥5 launches (cold
  too): opening must not be slower by more than the noise, focus ends in the reader, no error when the preview load ends after the switch.
- Probe: folder single click, book single click before/after (3+ launches).
- Between the two clicks the list rebuilds (selection, preview pane content, "show more", density of #8046): does the card stay in place (same State,
  position unchanged)? Also in the filter results (grid of search results in the library), attached libraries, personal books, zoomed UI, touch.
- The arena: is there any parent that holds the tap past the pointer-up event (context menu region, drag of a book, desktop swipe)? Then `_up` is
  already null and a double click would never open. Real-app check on Linux with xdotool: 50 double clicks at intervals 60-280 ms → 50 opens.
- Merge with #8046 head again.
BODY: keep the question to the maintainers at the end (one question). Result prbody/btn-click300-qa.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.
