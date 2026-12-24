READY
qa-btn-reader3 (independent QA, worker 99-U9; not the author of btn-readerA, btn-reader2 or btn-reader3) — branch perf/reader-rebuilds-btn-reader3-qa @ 844c5bac1 = upstream/dev 321f6da86 + readerA (2) + reader2 (2) + reader3 (2), cherry-picked, no merge commits. Merges clean with upstream/dev 50143c7e2 and with PRs #8046 #7939 #8120 #7528 #8144 #8114 #8160 #8163.
PR title: ביצועים: הקורא בונה מחדש רק שורות שהשתנו — Refs #1692. Ready for review (not draft).

## 1. The open quality question of the handover (משנה ברורה 60/64 + 29/31 "differences") — settled: harness, not the branch
- Cause: in משנה ברורה the reader shows a SECOND CombinedView (the companion ביאור הלכה). The equality snapshot keyed every SmartTextWidget under ANY CombinedView by its line index, so the scrolled snapshot mixed ביאור הלכה lines (e.g. scrolled "line 4" = `<h1>ביאור הלכה</h1>`) with משנה ברורה's. Same on dev: old harness, dev, pass A = 113 of 117 lines "differ" (qa-local/equal-mb-dev-oldharness.txt).
- Ground truth from the DB (read-only, line.heRef, book 3860): line 4 = "הקדמה, ב", line 157 = "ד, סא" — exactly what the FRESH reader showed; the scrolled "texts" were the companion's lines.
- Fixed harness (qa-local/qa_equal_test.dart: all SmartTextWidget texts per line in tree order, only the CombinedView whose tab is the probed tab; pass A wheel scroll 40 places, pass B commentators changed at the checkpoint, 10 places, fresh reader opened with the same commentators):
  | משנה ברורה | places | lines compared | differ | companion lines skipped |
  |---|---|---|---|---|
  | dev 321f6da86 | 50 | 237 | 1 | 675 |
  | branch 844c5bac1 | 50 | 237 | 1 | 699 |
  The single difference is the same on both sides: line 253, class `link-anchor-active` only in the scrolled snapshot (the test's pointer rests on an anchor marker = hover preview), as btn-reader3 found on שו"ע. No stale line.
## 1b. Branch, other books, fixed harness (qa-local/equal-other-br.txt; counters in the log are cumulative, per book below)
| book | pass A places / lines / differ | pass B (commentators changed) places / lines / differ |
|---|---|---|
| ברכות | 45 / 460 / 0 | 11 / 120 / 0 |
| שולחן ערוך, אורח חיים | 45 / 391 / 1 (line 1462: only `link-anchor-active` = test pointer hover; identical on dev per btn-reader3-fix) | 11 / 99 / 0 |
| בראשית | 35 / 517 / 0 | 9 / 138 / 0 |
| שבת | 35 / 310 / 0 | 9 / 78 / 0 |
| משנה ברורה (section 1) | 40 / 194 / 1 (hover, = dev) | 10 / 43 / 0 |
| total | 200 places / 1,872 lines | 50 places / 478 lines |
=> 250 places, 2,350 lines, 0 real differences (2 hover-only, both present on dev too).

## 2. Weak numbers (probe perf/action-probe-btn 6c34de0b1 >= 68c650bb3, --cpu weak, --warm 0, 5 launches a side, dev and branch ALTERNATING, same container; median [min..max])
| action | ui_cpu_ms dev | branch | max_build_ms dev | branch | ui_block_ms dev | branch | frames >50 ms dev | branch |
|---|---|---|---|---|---|---|---|---|
| scroll ברכות 2,000 lines | 7,702 [6,783..8,819] | 7,564 [7,174..8,058] (-2%) | 100 [96..166] | 100 [85..109] | 289 [201..382] | 250 [215..269] (-13%) | 441 | 414 |
| scroll שו"ע או"ח 2,000 lines | 9,962 [8,565..11,129] | 8,871 [8,046..9,120] (-11%) | 100 [97..116] | 88 [80..186] (-12%) | 280 [219..300] | 199 [167..228] (-29%) | 493 | 479 |
| open ברכות | 1,055 [402..1,240] | 363 [323..1,097] | 74 [23..97] | 82 [14..112] | 175 | 173 | 13 | 14 |
| line click | 726 [210..938] | 190 [85..1,061] | 6 [4..72] | 5 [4..6] | 103 | 82 | 4 | 4 |
| right click | 811 [380..938] | 483 [97..1,000] | 10 [8..27] | 6 [5..6] | 46 [18..113] | 136 [20..191] | 4 | 4 |
- The 105 s outlier of btn-reader3 did NOT reproduce: 5 branch launches scrolled ברכות in 38.2-41.7 s (dev 39.9-43.2 s). Most likely container noise, as its author guessed.
- Right click ui_block on weak (46 -> 136): looked at per launch (qa-local/t/weak-*.tsv). In the 4 high branch launches the longest lag is 470-600 ms AFTER the click (the menu is already shown at 190-250 ms) and is waiting, not work: lag_wait 90-159 ms + quota-throttled 60-123 ms, own UI work in it 17-19 ms. Dev has the same pattern in 2 of 5 launches (73 ms @359, 113 ms @588). Own UI CPU of the action fell (811 -> 483), longest build fell (10 -> 6), menu time equal (220 -> 210), and on normal (no CPU quota) right click is not slower (ui_block 41 -> 33, content 189 -> 179, 3+3). notes/btn.md section 8 correction: on weak ui_block is not a work measure. => not a regression, but written here so the coordinator can decide.
- Honest reading: on weak, scrolling SA is measurably better (UI CPU -11%, longest frame build -12%, UI block -29%); ברכות scrolling and the clicks are inside the noise in time, but their rebuild counts halve or more. Parts: the scroll gain is reader3 (currentTitle) + reader2 (late states); the click counts are readerA; nothing on weak is worse in own work.

## 3. Deterministic counts, real app, normal, 3 launches a side alternating (--count-builds)
| action | widgets dev | branch | SmartTextWidget dev | branch |
|---|---|---|---|---|
| open ברכות (commentators none) | 12,711 / 12,682 / 12,682 | 12,022 / 12,697 / 12,672 | 120 | 120 |
| line click | 3,011 x3 | 1,600 x3 | 31 | 1 |
| right click | 3,450 / 3,440 / 3,440 | 2,047 / 2,037 / 2,047 | 30 | 0 |
"open ברכות 10,740 -> 12,578" of the previous run was one sample: repeated 3+3, it does not grow (median 12,682 vs 12,672).
Scroll counts (previous QA run, same branch): SmartTextWidget ברכות 6,503 -> 2,708, שו"ע 10,043 -> 2,579.

## 4. Code review (independent): every field that no longer clears the items is (a) read only by the context menu, which now reads the live bloc state (linksLoading, commentatorGroups, availableCommentators, unresolved/commentatorsLoaded/LoadSucceeded/rare), (b) not read by any item (currentTitle: only the menu, the plugin selection event and the commentary card read it, all from the live state), or (c) compared per line (divineNames.spansAt, bodyAnchorLinksAt incl. shownCommentators) / per selected item (activeCommentators -> the commentary card and commentaryAfter only when selected; joins recomputed each build). Anchor styles depend on links identity (still a full clear). Any other or future field = full clear. onSingleTap uses the live `selection` state. exitSelectionMode() notifies only on a real change; its single listener is CombinedView._onSelectionModeChanged.

## 5. Checks
- 3 new/changed test files (re-run here): branch 13/13 pass; dev 321f6da86 with the same test files: 5 pass, 8 fail (all 8 new tests, in the build counts).
- test/text_book (previous run of this QA, same branch head): branch 4,119 pass / 1 skip / 0 fail, dev 4,111 / 1 / 0.
- dart analyze, dart format, ui_lint: clean (previous run of this QA, same head; no lib change since).
- merge-tree: clean with upstream/dev 50143c7e2 and #8046 #7939 #8120 #7528 #8144 #8114 #8160 #8163.

## Not done (say so)
- The long stale-line list of the QA note (notes, highlight, search term, font size, nikud, holy-name style, line numbers, personal-book edit, corrections, workspace change, back/forward, Shift+click, Esc after drag) was NOT run one by one in the real app. By code: none of these is among the 11 neutralised fields — each one still clears all items as on dev (notes via noteMap identity, font/nikud/settings via build() which clears _readerItems, highlight/search/selection via shouldRebuildIgnoringSelection), so the change cannot keep a stale line for them. Real-app proof exists for scrolling and commentators change (sections 1, 1b).
- weak 5+5 (not 7+7): the noise ranges are given.

Files: qa-local/ in wip/qa-btn-reader3 (scenarios qa_equal_test.dart, qa_timing_test.dart, results equal-*.txt, t/*.tsv, t/weak-medians.txt, t/count-*.built.txt).
Reproduce: copy qa-local/*.dart into integration_test/action_probe/ of a worktree with the probe files of perf/action-probe-btn (untracked), then
  R3_BOOKS='משנה ברורה' QA_PASS=AB ACTION_PROBE_DUMP=eq.txt tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/qa_equal_test.dart --cpu normal --runs 1 --warm 0 --out eq.tsv
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/qa_timing_test.dart --cpu weak --runs 1 --warm 0 --out weak.tsv   (x5 per side, alternating; one app at a time: the app is single-instance)
  python3 med.py weak-dev.tsv weak-br.tsv
