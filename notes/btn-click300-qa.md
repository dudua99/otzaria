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

## HANDOVER 24.12 14:45 (the run was stopped by the 5-hour usage limit; its container is gone, only what is pushed exists)
Done, do not repeat: both required corrections + one more finding (modifier/selection clicks wait like before) are pushed: perf/first-click-now-btn-click300
@ 81ea22d74 (tests 0dd9f1ab3 fail 5/11 on f085b0eda, pass on dev). Related suites (59 files): branch 1,253 pass / 0 fail; dev 1,250 / 3 (the 3 speed tests, expected).
ui_lint, analyze, format clean; merge with #8046 clean, no other open PR touches the files. Normal probe, 5 launches x 4 samples, medians dev -> branch:
folder single click content 526 -> 116 ms, CPU 3,595 -> 2,155 ms; book single click 519 -> 114 ms, CPU 3,890 -> 2,525; double click opens a book 296 -> 262 ms (not slower).
Left: (1) xdotool, 50 real double clicks at 60-280 ms on a book card in the real app: 50 opens, one tab each, nothing clicked inside the reader;
(2) weak dev/branch with perf/action-probe-btn >= 68c650bb3, 3 launches; (3) review `_waitingCount` (static, all cards): it can never stay > 0 after a card was
disposed, a route change, or a pointer cancel (test); (4) merge test with upstream/dev cd5783445 or newer; (5) prbody/btn-click300-qa: VERDICT + final Hebrew BODY.
