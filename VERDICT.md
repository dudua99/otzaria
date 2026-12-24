READY
btn-reader3 — perf/reader-scroll-batches-btn-reader3 @ 63ebf511d (2 commits on top of perf/reader-late-passes-btn-reader2 @ defe206010; base upstream/dev b872addec; merges clean with dev cd5783445).
PR title (one PR together with btn-reader2, as the coordinator decided): ביצועים: הקורא בונה מחדש רק שורות שהשתנו — בפתיחת ספר ובגלילה
Commits: 9f16ffc67 test (fails on defe206010: every line rebuilt on a currentTitle-only state), 63ebf511d fix (currentTitle added to _withLineScopedFields).

## Measure first (step 1 of the note) — instrumented local build, normal, 1 launch, 2,000 lines of wheel scroll (120 px a notch, 25 ms apart)
Local counters (r3-local/instr.patch in wip/fix-btn-reader3, never committed): full clears of _readerItems by cause, item builds, builds whose input (text + links of its lines + selection) was identical to the previous build of the same item.
| book | item builds | identical to previous build | full clears | cause |
|---|---|---|---|---|
| ברכות | 6,218 | 4,218 (68%) | 99 | 83 currentTitle only (props diff index 54), 16 links window |
| שולחן ערוך, אורח חיים | 10,498 | 8,518 (81%) | 232 | 216 currentTitle only, 16 links |
| משנה ברורה (18,119 lines) | 11,746 | 9,700 (83%) | 505 | 502 content ranges; the items were already gone: CombinedView.build() clears _readerItems on every widget.data change |
=> well over the 20% "go on" line. The biggest single cause in Gemara/SA: the running title (currentTitle) changes at every chapter/daf boundary while scrolling, and the state comparison treated it as a reader change.

## The win (probe, real app, library v44, Linux profile, 1280x800; line builds = SmartTextWidget, from --count-builds)
| book | dev b872addec | branch 63ebf511d | change | all widgets dev -> branch |
|---|---|---|---|---|
| ברכות | 6,889 | 2,704 | -61% | 458,677 -> 306,409 (-33%) |
| שו"ע או"ח | 10,836 | 2,567 | -76% | 773,765 -> 481,984 (-38%) |
| משנה ברורה | 14,992 | 14,850 | -1% | 1,370,157 -> 1,367,689 (0%) |
Times, normal, 5 launches each, median [min..max] (scroll window ~40-47 s):
| book | ui_cpu_ms dev | branch | max_build_ms dev | branch | ui_block_ms dev | branch | frames>50ms dev | branch |
|---|---|---|---|---|---|---|---|---|
| ברכות | 10,884 [10,597..11,200] | 10,803 [9,919..10,937] | 56 [48..71] | 59 [44..68] | 119 [93..146] | 109 [98..159] | 438 | 432 |
| שו"ע | 13,645 [13,036..14,043] | 12,950 [12,201..14,010] | 54 [49..72] | 47 [44..74] | 92 [85..117] | 90 [73..134] | 532 | 507 |
Honest reading: on normal the UI-thread time is within noise (-1% / -5%): the kept lines were cheap to rebuild because their render objects did not relayout (same text). The win is the count (the note's threshold: >= 30% fewer line builds while scrolling): -61% / -76%.
Weak (cgroup v1 40% of core 0, 4 GB, raster outside the quota; probe 68c650bb3), ברכות only, 5 launches each side (r3-weak.tsv holds a 6th, earlier valid launch of the same binary, run=1 first row; not used):
| | dev b872addec | branch 63ebf511d (runs 1-5) |
|---|---|---|
| ui_cpu_ms | 10,471 [10,064..10,760] | 9,666 [5,958..9,835] (-8%) |
| max_build_ms | 175 [112..214] | 132 [110..468] |
| ui_block_ms | 326 [278..384] | 345 [294..773] |
| frames over 50 ms | 409 [389..413] | 413 [158..420] |
Branch run 3 is an outlier: the 2,000-line scroll took 105 s instead of ~45 s (one 468 ms build, 1,195 ms raster) — not seen in the other 4 branch launches nor on dev; cause not identified (container noise is likely, as its CPU total is a third of the others). QA: repeat the weak pair. On weak both sides still have frame builds over 50 ms while scrolling; the remaining per-batch rebuilds (content ranges, links windows) are the next candidates. SA weak was not measured (time).

## Equality (notes/btn-reader2.md "Proof" + this note): scroll, snapshot, compare to a fresh reader at the same place
Scenario r3-local/reader3_equal_test.dart: per book, wheel-scroll in steps of 25 notches (~45 lines), wait for quiet (3 x 600 ms + settle), snapshot the text (SmartTextWidget.text) of every built reader line; then for each checkpoint open a NEW tab at that line, wait for its lines + quiet, and compare the same line indices.
Branch 63ebf511d: 200 places, 1,792 lines compared. ברכות 45 places / 460 lines 0 differ; בראשית 35 / 517 lines 0; שבת 35 / 310 lines 0; שו"ע או"ח 45 / 391 lines 1 differ; משנה ברורה 40 / 114 lines 93 differ.
Same scenario on dev b872addec for the two books with differences (85 places): שו"ע 1 differ, משנה ברורה 95 differ.
- שו"ע line 1462: `link-anchor-active` only in the scrolled snapshot = the test's mouse pointer rested on an anchor marker (hover preview). Identical on dev. Not a cache effect.
- משנה ברורה: 75 of the branch's 78 differing lines differ IDENTICALLY on dev (same line, same scrolled text, same fresh text). The 3 others (lines 206-208, checkpoint 206) were not a checkpoint on dev (dev's scroll stopped at other places) and have the same shape as the dev ones. Shape: on lines with a section heading / section source the scrolled snapshot holds the heading (<h3><a class="section-source"...>) or another sub-section's text and the fresh one the body, or the `section-marker` link only in the fresh one. The harness keeps ONE SmartTextWidget per line index (lines with a heading have two) and משנה ברורה reloads content in ~4-line ranges while scrolling; this book's counts are unchanged by the fix (14,992 vs 14,850) and it had only 3 currentTitle-only clears in 2,000 lines. => pre-existing / harness, not caused by the change. QA: improve the snapshot to keep all SmartTextWidgets per line (list) and re-run both sides on משנה ברורה; if a real scrolled-vs-fresh difference remains on dev, it is a separate pre-existing bug (section markers after content ranges) worth its own item.
Files: results/equal-r3.txt (branch, all 200 places), results/equal-dev.txt (dev, 85 places) in wip/fix-btn-reader3.

## Why nothing else changes
currentTitle is read in the combined view only from the live bloc state: the context menu (_buildContextMenuForIndex reads _textBookBloc.state since btn-reader2, incl. buildReaderPluginMenuEntries), the plugin selection event (reader.selection_changed: `_textBookBloc.state`), the commentary card's plugin entries (context.read<TextBookBloc>().state). No item build reads it (grep of lib/text_book/view/combined_view, reader_line, commentary_list_items). The neutralisation applies only when every other prop is equal, so any other change still clears as before.

## Tests
New test in late_state_item_rebuild_test.dart: reader2 head 5 pass + new 1 FAIL (all lines rebuilt); branch 6/6. Related 85 files (everything that uses CombinedView / combined_book_screen / reader_build_policy): 1,280 pass, 0 fail. dart format clean. merge-tree vs #8144 #8120 #8114 #7939 clean; #6319 (7 conflicts) and #3036 (1) conflict identically on dev (settings files), nothing new.
Net lib lines (this unit): +2 (one field + one comment line). Together with btn-reader2: +54.

## NOT done in this run (say so to QA)
- weak: שו"ע not measured; ברכות measured once (5+5), one outlier launch on the branch (above).
- equality harness keeps one text per line; משנה ברורה comparison to redo with all texts per line (above).

## Candidates looked at
| candidate | numbers | verdict |
|---|---|---|
| currentTitle-only states clear all lines | 83/99 clears (ברכות), 216/232 (שו"ע) | FIXED (63ebf511d) |
| links windows while scrolling | 16 clears per 2,000 lines, 570-723 item builds (~10% of the branch's builds) | next: per-line listEquals of linksByLine is cheap, but anchorStyleIndexByCommentator is computed from ALL links (a new commentator in the window can shift every line's style index) -> must also compare that map; numberedNoteLinks per line. Not done: in doubt = rejected. |
| content ranges while scrolling (long books) | משנה ברורה 502 content states / 2,000 lines, 83% identical rebuilds; both CombinedView.build() (`_readerItems.clear()` at its top on every widget.data change) and buildOuterList (contentVersion) clear | next, bigger: needs per-line content diff (state.contentChanges already carries the changed ranges) + _sectionHeadingsByLine/segments equality + a safe way to tell a data-only didUpdateWidget from a setState in build(). Also the bloc loads ~4 lines per range here (502 states, each List.of(content) of 18k lines) — text_book_bloc.dart has 5 open PRs, not touched. |
| book (heCategories) pass | 0 during scrolling | nothing to do here |

## Commands to reproduce (QA)
Scenario files are local (not for a PR): wip/fix-btn-reader3 r3-local/ (reader3_scroll_test.dart, reader3_equal_test.dart, instr.patch, measure2.sh, results/).
  copy them to integration_test/action_probe/ in a worktree of the branch with the probe files of perf/action-probe-btn (>= 68c650bb3) untracked;
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader3_scroll_test.dart --cpu normal --runs 1 --warm 0 --count-builds --out count.tsv   (line builds: SmartTextWidget=N in the 'built' log line of app.log)
  tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader3_scroll_test.dart --cpu normal --runs 5 --warm 0 --only 'scroll gemara,scroll shulchan aruch' --no-build --out normal.tsv
  ACTION_PROBE_DUMP=equal.txt tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/reader3_equal_test.dart --cpu normal --runs 1 --warm 0 --out equal.tsv
  git apply r3-local/instr.patch  -> the r3 counters (clear causes, identical rebuilds) in the probe log ('r3 ...' lines) with the older scenario r3-local/reader3_scroll_test.dart of wip commit 86fe205fe.
Note: the scroll scenario opens books with commentators: const [] (as reader2's QA did); links still load.
