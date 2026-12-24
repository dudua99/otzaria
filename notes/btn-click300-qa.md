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

## COORDINATOR 24.12 16:05 — double clicks lost on a weak computer: how to fix (do it in this QA unit, do not stop at NOT READY)
Your finding (46/50 opened on weak, 12/12 on dev) is a quality blocker. `FirstTapNow` decides by Timer liveness; the first click now works ~300 ms on the UI thread, so the timers say nothing about the time between the clicks.
1. Decide by the events, not by timers. Keep `down` and `up` of each click. Flutter's own recognizer: the second **down** must come ≤ `kDoubleTapTimeout` after the first **up**, and ≥ `kDoubleTapMinTime` after the first **down**. The branch measures up → second tap (= second *up*), so a real double click with a slow press is lost too (gaps 235/262). Add `onPointerDown` to the Listener; `gap = down2.timeStamp - up1.timeStamp`, `bounce = down2.timeStamp - down1.timeStamp < kDoubleTapMinTime`.
2. `_previous` must not be cleared by a timer that fires late or early; it is replaced by the next click, and whether it is still valid is computed from the timestamps when the next click comes. A timer stays only for the clicks that wait (`waitIf`). There too: a second click that was made in time but is handled after the timer → check what dev does and be no worse.
3. ‼ Timestamps on Windows: the embedder stamps the event with the clock at the moment the window message is HANDLED (verify in `flutter_windows_view.cc`, SendPointerEventWithData), and with merged platform/UI threads that is after our own work. So add the time the first click kept the thread busy: measure from the start of `onTap` to the end of the frame it caused (Stopwatch + one post-frame callback) and accept `gap <= kDoubleTapTimeout + busy`. Consequence to check and write in BODY: on a slow computer a second click on the same card slightly later than 300 ms also opens it (Windows itself allows 500 ms); a click on ANOTHER card is never affected.
4. Tests (must fail on 81ea22d74): the first onTap blocks 400 ms, second click with real gap 100 ms → opens once; slow press (down2 at 250 ms, up2 at 380 ms) → opens; gap 350 ms without busy time → two single clicks; bounce 20 ms → one click; triple click → opens once.
5. Real input again: ≥ 200 xdotool double clicks on weak and ≥ 100 on normal, gaps 60–290 ms, book card and folder card, dev against branch. Branch must open every one that dev opens. Anything less = the perf change is dropped for the double-clickable cards (then: selection at once, preview after the window, as a fallback; measure it).

## btn-click300 qa2 (coordinator, 24.12 16:25) — the last step before the PR
The QA is READY @ 555e568ae: on weak the branch opened 46/50 real double clicks and dev 42/50, so the branch is not worse. It is still decided by timers that fire late on a busy thread, and a weak WINDOWS computer was not measured (merged threads, event time = time of handling). The section "COORDINATOR 24.12 16:05" above solves this at the root: do points 1–4 of it on the branch (one commit with tests that fail on 555e568ae, one with the change; the file should get shorter, not longer), then point 5.
Target on weak: more than dev, aim for 50/50 or 200/200. If a real double click is still lost, find out where (is the event lost before FirstTapNow? in the harness?) and write it down.
Then prbody/btn-click300-qa2 with VERDICT.md and the full updated BODY.md (start from prbody/btn-click300-qa:BODY.md; keep the question to the maintainers at the end; write the new double-click numbers).

24.12 17:10 COORDINATOR: I read FirstTapNow at 631751877 — accepted, the length is fine (do not shorten it further). Only point 5 is left (real double clicks), then push to the branch and write prbody/btn-click300-qa2.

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
