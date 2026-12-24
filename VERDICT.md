READY
btn-comm3 — perf/commentators-tab-same-chapter-btn-comm3 @ 3adb3b453 (3 commits on upstream/dev 321f6da86: test, fix, test import cleanup). Continued from 99-U7's claim (FINDINGS in wip/fix-btn-comm3), prbody pushed by 99-U1 per HANDOVER 24.12 20:15; coordinator decision (b) of 24.12 16:45 implemented as written.
PR title: ביצועים: כרטיסיית המפרשים אינה קוראת שוב קישורים שכבר נטענו לפרק

## F — what the user really does (correction of the note)
The commentators tab has its OWN TextBookBloc (lib/tabs/models/commentators_tab.dart: "יוצר BLoC עצמאי ... פועל לגמרי בנפרד"). A line click in the reader does NOT reach it:
probe on dev, combined tab (book + commentators tab side by side), 6 reader line clicks -> 0 link reads of the tab (linkreads log). The listener on selectedIndex
(commentators_tab_screen.dart:762) fires only for the tab's own bloc.
The real path: in the tab's navigation the user picks a chapter row (`_onChapterSelected` -> `_loadLinksForChapter` -> LoadAllLinksForIndices(chapter), window
chapter-150 .. end+200, all targets) and then clicks its rows one after the other (`_selectParaInChapter` / `_selectVerseInChapter` -> LoadAllLinksForIndices(row lines),
window row-150 .. row+200 = INSIDE the chapter window). On dev every row click re-read the whole window from the DB (בראשית ~35,000 links).

## Fix (design (b), only in _onLoadAllLinksForIndices + one helper next to _isLinksWindowSufficient)
Skip when ALL hold: no link load running/pending (_isLoadingLinks, _pendingLinksReload, _pendingForceLoadIndices), linksLoading and awaitingInitialLinks off; same book;
_loadedLinksTargetBookTitlesSignature == all-targets AND _appliedLinks.signature == all-targets AND _appliedLinks.bounds == the loaded window (=> that load was applied,
same generation: _resetLoadedLinksWindow bumps the generation and clears both); requested window fully inside the loaded window (no threshold). Else: load as today.
Net lib lines: +33 (text_book_bloc.dart only).

## Checks asked by the coordinator
- Does the reader's own window load replace the all-target links after every click? In the DEFAULT mode (commentaries beside the text, splitedView=true) no: a click starts no
  reader load. In "commentaries below the line" (showSplitView=false) YES: `_onSelectionEvent` (text_book_bloc.dart:2476, branch `_isCommentariesBelowMode`) starts
  `_loadLinksInBackground(book, [index])` with the SHOWN targets; its signature differs, `_isLinksWindowSufficient` fails, and the apply replaces the all-target list
  (replaceExisting, :3670). Then the skip does not happen and the next request reads again, exactly as today (test 'מפרשים מתחת לשורה'). In the real app this concerns only
  a commentators tab whose own bloc is in that mode; nothing loaded was changed.
- Must still reload: RefreshLinksForCurrentWindow (workspace / refresh) -> shown-target load changes the signature -> next request reads (test); user commentator change
  -> same (test); failed load -> the window is not recorded -> next request reads (test); a load running/pending -> request queued and read after it (test); another chapter
  / window not covered -> read (test); external UpdateLinks -> _appliedLinks.bounds null -> read; another book / reload / library update -> _resetLoadedLinksWindow or a new
  bloc; links trimmed by retainLines -> only by an apply, which replaces _appliedLinks with its own window/signature; _releaseLinksOutsideWindow keeps the loaded window.
  Personal/attached links are merged inside getBookLinksInRange; nothing in the bloc listens to their changes today (the reader's own _isLinksWindowSufficient skips the
  same way), so a new user link shows after the next real load, as in the reader.
- Waiting indicator: the skip returns before SetLinksLoading(true) and never while another load runs (condition), so linksLoading is never left on or hidden (test checks
  linksLoading false after skipped clicks).

## Numbers
In-app, real v44, probe perf/action-probe-btn @ 68c650bb3, scenario btn-comm3/comm3_tab_test.dart 'verse click in commentators pane' (combined tab: בראשית + its
commentators tab; tab navigation: פרק א, then its rows), 5 launches x (1 cold + 3 warm) per side, medians; link reads counted by a local log in getBookLinksInRange.
| | dev | branch |
|---|---|---|
| weak: link reads per row click | 1 (20 reads, 59.0 s total, 2.95 s each) | 0 in 16 of 20 clicks (4 reads in 1 launch, see below) |
| weak: process CPU in the action window | 8,235 ms | 5,250 ms (-36%) |
| weak: max frame build | 203 ms | 88 ms |
| weak: lag_wait / ui_block | 490 / 588 ms | 100 / 161 ms |
| weak: reaction | 424 ms | 299 ms |
| normal: link reads per row click | 1 (25 reads, 20.3 s) | 0 (0 of 25) |
| normal: widgets built per click | 15,460 | 7,794 (-50%) |
| normal: process CPU | 8,685 ms | 5,550 ms (-36%) |
| normal: max frame build / ui_block | 96 / 138 ms | 46 / 69 ms |
| normal: reaction | 265 ms | 239 ms |
"content" of the probe is the tab's navigatedIndex (set synchronously at the tap), so it equals reaction; the cost removed is the background read + the apply +
the tab rebuild that followed it (visible in CPU, widgets, max build).
Harness (real bloc + repository, normal): row click בראשית 590 ms -> 0, ברכות 95 -> 0, משנה ברורה 11 -> 0 (230 row clicks: 230 reads -> 0).
Limit (unchanged behaviour, missed win only): a row clicked while the chapter load is still running (weak: 2.5-7.7 s) is queued (_pendingForceLoadIndices) and
read after it; that load records the row's window, so later rows of the chapter read again until the next chapter pick (weak launch 4: reads 0-202..0-205).
Covering this needs the same check for the pending request in the finally block of _loadLinksInBackground (~text_book_bloc.dart:3720), outside the scope the
coordinator allowed -> "next".

## Equality (real v44 read-only, link indexes verified = the 6 release indexes)
Real TextBookBloc + real TextBookRepository, before (dev bloc) and after, same clicks:
- tab path: chapter row then every row of it — בראשית 4 chapters, ברכות 4, משנה ברורה 3: 241 clicks (230 rows, 214 on lines with links): state.links (ordered) and
  linksByLine of the clicked line identical in all 241 (wip btn-comm3/eq2_dev.tsv, eq2_fix.tsv).
- selection path (UpdateSelectedIndex + chapter request per line): 350 clicks (בראשית 110, ברכות 84, משנה ברורה 156): identical (eq_dev.tsv, eq_fix.tsv).

## Tests
New test/text_book/bloc/commentators_tab_same_chapter_links_test.dart: dev 5/7 (the 2 count tests fail: 5 reads, 2 reads), branch 7/7.
Related: flutter test -j 1 test/text_book/bloc test/text_book/view/commentators_tab_multi_select_test.dart test/text_book/view/heading_section_anchor_markers_test.dart: 374 pass, 0 fail.
flutter analyze (changed files) clean; dart format clean.
merge-tree: clean with #7939 #7528 #8144 #8046 #8120 #8160 #8114; #6319 #6220 #3036 already conflict with dev (hold nothing, notes/btn.md §9).

## C, D
Not in this result (numbers only, per the handover; a later note if anything is found). Not tested here: the full suite (runs in CI).
merge-tree with upstream/dev 50143c7e2 (24.12 17:25Z): clean; text_book_bloc.dart unchanged on dev since 321f6da86.


## Reproduce
- count test: flutter test test/text_book/bloc/commentators_tab_same_chapter_links_test.dart
- equality/time: wip/fix-btn-comm3 btn-comm3/comm3_equality_rows_test.dart -> test/zz_local/, OTZARIA_BENCH_DB=<v44>/books/seforim.db OTZARIA_BENCH_OUT=x.tsv flutter test test/zz_local/comm3_equality_rows_test.dart (once with dev's text_book_bloc.dart, once with the branch's).
- probe: worktree of the branch + `git checkout origin/perf/action-probe-btn -- tool/perf_probe integration_test` + btn-comm3/comm3_tab_test.dart -> integration_test/action_probe/;
  btn-comm3/run_sets.sh (dev/fix x normal/weak x 5 launches, --only 'verse click in commentators pane'). The link-read counter is a local edit of
  TextBookRepository.getBookLinksInRange (appends to a log), never committed.
