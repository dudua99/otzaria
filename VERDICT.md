NOT READY
DROP: the preview comes LATER than on dev (normal: median 376 vs 354 ms, p90 442 vs 380, max 539 vs 383; every quantile later, 20 real clicks a side). notes/btn-click300e.md: "READY only if ... the preview is not later than today. Otherwise write DROP ... no further round."
Branch: perf/first-tap-look-btn-click300e @ 7b189ff5e (3 commits on upstream/dev 6bd20bed1; measured build = f074f9ded, same logic). No PR.
PR title (if ever): ביצועים: לחיצת עכבר על כרטיס בספרייה נראית נבחרת מיד, בלי לשנות את זיהוי הלחיצה הכפולה

## What was tried (step 2)
dev's recognition untouched (DoubleTapGestureRecognizer + InkWell tap = preview after the window, as today). Added only the look: a mouse primary click-up on the card itself (not on a link / info / menu button, < kTouchSlop, < kLongPressTimeout, no Ctrl/Shift, no selection) sets a local ValueNotifier `_pressedBook`; `_PressedLook` rebuilds only the two affected cards (test: exactly 2 BookGridItem rebuilds); reset on previewBook change and on double tap. No timer, no new recognizer, no global state. lib net +87 (300d +69): over the target.

## Step 1: why double clicks are lost (event log in the scenario, not in lib)
Every pointer down/up logged as it reaches GestureBinding (dispatch time + the event's own timeStamp), frames > 30 ms. Classes: b = delivered late (second down dispatched < 40 ms after the first down although the timestamps are 60-157 ms apart: the burst makes DoubleTap's kDoubleTapMinTime countdown (a 40 ms Timer) not yet fired -> new series; or up1->down2 dispatch > 300 ms); c = xdotool sent the second click 1 ms after the first (harness); ? = both clicks dispatched in time and in order, no tab within 1.5 s (the scenario cannot tell "not recognized" from "tab opened late").
Weak (one core 40%, 4 GB), 100 real double clicks a launch, gaps 60->280 ms, launches interleaved:
| side | opened | b | c | ? |
|---|---|---|---|---|
| dev 6bd20bed1 (2 launches) | 184/200 | 6 (60,76,78,142,144,151; 3 of them while my own test run loaded the other cores) | 0 | 10 |
| this branch (2) | 192/200 | 1 (262: down2 dispatched 51 ms late) | 2 | 5 |
| 300d rebased d37f0abb7 (2) | 195/200 | 1 (62) | 0 | 4 |
Normal: dev 100/100, branch 100/100. => the earlier 300d result (191 vs 195) is within this noise; kind b exists on dev itself.

## Step 3: single click (real mouse click, xdotool; first frame where the card looks selected / where the preview panel shows the book)
| | look median / p90 | preview median / p90 / max |
|---|---|---|
| dev weak | 687 / 895 | 687 / 895 / 1095 |
| branch weak | 119 / 219 | 685 / 1019 / 1485 |
| dev normal | 354 / 380 | 354 / 380 / 383 |
| branch normal | 56 / 87 | 376 / 442 / 539 |
The look is 5-6x earlier, but the preview is later (normal clearly; weak tail). Likely cause: the extra frame of the look (software raster here, llvmpipe ~100 ms a frame) is still in the pipeline when the window ends. Not proven on a GPU machine; by the rule this is a DROP.

## Tests (for the record)
New group "לחיצת עכבר על כרטיס: נראה נבחר מיד (btn-click300e)": 4 tests; branch 4/4, dev 2 fail (look at once x2) / 2 pass (touch+Ctrl, drag+info button). Related suites (59 files: test/library/view + everything importing library_browser/grid_items): branch 1240 pass / 1 skip / 0 fail; dev 1231 pass / 9 fail / 1 skip (2 = the new tests; 7 PDF preview tests failed under load during two builds and pass on dev when rerun alone: 10/10). analyze, format, ui_lint clean. merge-tree vs dev and vs #8046 (6a110a34d) clean.
Data + scripts: wip/fix-btn-click300e click300e/ (classify.py, agg.py, med.py, SUMMARY-weak.txt, SUMMARY-click1.txt, *.events, *.results, xdo300_test.dart, click1_test.dart).
