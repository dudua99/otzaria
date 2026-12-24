READY
QA btn-click300 (library, theme a): perf/first-click-now-btn-click300 @ 555e568ae (3 QA commits on f085b0eda: tests 0dd9f1ab3, fix 81ea22d74 — earlier run of this unit; test 555e568ae — this run).
PR title: ביצועים: לחיצה אחת על כרטיס בספרייה בוחרת מיד, בלי לחכות ללחיצה כפולה — Refs #1692 (partial: list rows after #8046, search results = btn-click300b).
Required corrections (notes/btn-click300-qa.md): 1 preview pane off = today's wait, 2 bounce < kDoubleTapMinTime is not a double — done in 81ea22d74 (tests fail 5/11 on f085b0eda, pass on dev and branch). Extra: Ctrl/Shift/selection clicks wait like today.
Quality search (btn.md §0), real app, v44, Linux:
- xdotool, 50 REAL X double clicks on the book card, gaps 60-280 ms: normal branch 50/50, dev 50/50 (one tab each time, card never moved).
  weak (68c650bb3): branch 46/50, dev 42/50 — the weak harness drops real double clicks on dev too; the branch is not worse.
- probe's synthetic double click (2 Dart taps 100 ms apart) on weak: dev 12/12, branch 8/12. NOT a user case: the 2nd tap is sent from a Dart timer that fires only after the preview frame; with real X input (above) the branch is not worse. Noted so nobody re-finds it.
- _waitingCount (static): cannot stay > 0 after dispose / window end / pointer cancel — new test test/widgets/misc/first_tap_now_test.dart 4/4; removing _setWaiting(false) from dispose makes all 4 fail.
Numbers (medians dev -> branch): normal 5x4: folder click content 526->116 ms, book click 519->114, double click open 296->262. weak 3x4 (>=68c650bb3): folder click content 606->182 ms warm (614->221 cold), frames 8->5; book click 415->301 (noise 477); double click open 758->774 (noise).
Tests: 3 touched files 143 pass 1 skip 0 fail; 59 related files (prev run of this unit, 81ea22d74): branch 1,253 / 0 fail, dev 1,250 / 3 fail (the new speed tests). analyze/format clean, ui_lint 0 new.
Merge: clean with upstream/dev cd5783445 and #8046; no other PR >= 7800 touches library_browser.dart/grid_items.dart (7857 already conflicts with dev).
Net lib: +166 (new 129-line widget incl. doc comments). Over the +40 rule of round24 — the coordinator decides (300 ms removed from every library click).
Open decision (in BODY): the card is highlighted in the preview between the two clicks of a double click.
Local check advisable: a double click on a book card on a weak WINDOWS PC (input timestamps/threads differ from Linux), preview pane on; and with the pane off it must behave exactly as today.
Data: wip/qa-btn-click300 (qa-btn-click300/: scenarios click300_test.dart, xdo300_test.dart, xdo300.sh, xdo_run.sh, res/*.tsv, *.results, compare-weak.md).
