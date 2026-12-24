READY
Branch: perf/in-book-search-reader-lines-btn-nav @ 3256d0e8e (on upstream/dev 8baff6110). 2 commits: test 2b7509f84 (fails on dev: getBookContent reads Expected 0, Actual 1), fix 3256d0e8e.
PR title: חיפוש בספר: שימוש בשורות שכבר בקורא במקום קריאת הספר כולו מהמסד
What: the in-book search (simple mode, the default) re-read the whole book from the DB + split it on every first search in a newly opened search pane, although the reader already holds every line after its background warming (budget 48M chars). Now it uses TextBookLoaded.content when every line is loaded (same book object); otherwise it reads as before. No cache, no new state. Net lib: +12 (+13/-1), one file (lib/text_book/view/text_book_screen.dart).

Before/after (real app, Linux profile build, Xvfb, library v44, action probe; normal = 5 launches per side, medians):
| action | before | after |
| search 'אלהים' in מיקרופדיה תלמודית (88,183 lines), click -> results, cold | 3,522 ms | 2,358 ms (-33%) |
| same, warm (book + pane reopened in the same process) | 2,456 ms | 1,329 ms (-46%) |
| CPU until quiet cold / warm | 18,900 / 15,400 ms | 15,490 / 13,245 ms |
| RSS after the action cold / warm | 1,018 / 1,066 MB | 974 / 1,019 MB (-44 / -47) |
| frames during the action cold / warm | 42 / 34 | 34 / 26 |
| בראשית (small) cold / warm | 722 / 644 ms | 646 / 537 ms (within noise) |
Weak profile (one core, 40%, 4 GB; 5 launches per side, big book only; software raster, so absolute times are far above a real weak PC):
| search in מיקרופדיה תלמודית, cold | 14,417 ms | 11,007 ms (-24%) |
| same, warm | 9,798 ms | 5,508 ms (-44%) |
| longest UI-thread block cold / warm | 1,485 / 1,205 ms | 313 / 184 ms (the main isolate no longer receives the whole-book string + 88k split lines) |
| RSS cold / warm | 961 / 996 MB | 915 / 956 MB |
Removed work alone (getBookContent+split, local harness, median of 5): median book 7.6 ms (one core 10.5), p90 43.9 (61.6), p99 73.6 (76.3), largest 1,104 (1,357): the time win is for roughly the largest tenth of books; the memory win (no second copy) for every book.
Equality: reader's warmed lines (640-line getBookContentRange chunks, as the reader) == splitContentLines(getBookContent) for 257 v44 books (20 largest + 240 random): 257 equal, 0 different.
Tests: new test file 2/2 (1 fails on dev). flutter test test/text_book/view -j 2: branch 2,751 passed / 0 failed; base 2,749 / 0. analyze clean, format clean.
Conflicts (git merge-tree): none new vs #8120 #7528; #6220 same conflict set as dev. Hunks of #8046/#7939 in text_book_search_screen.dart untouched (the change is in text_book_screen.dart:3069-3106, outside the hunks of #8120 #7528 #6220).

Ledgers: FILES.tsv (23 files; HONEST: 8 read fully, the rest partially/handlers only — the unit ran out of time for a full line-by-line read), ACTIONS.tsv (17 rows for ~30 handlers: grouped where the handler is a tab/scroll call with no I/O; 4 actions probed).
Candidates looked at:
| candidate | number | verdict |
| in-book search re-reads the whole book (N1/N2) | -1.1 s, -44 MB on a big book | FIXED |
| opening the nav panel builds 21,566 widgets (N3), 438 ms normal | 1 launch | next: toc_navigator_screen.dart / nav_side_panel.dart are in #8046 hunks |
| TOC jump 12,795 widgets (N4) | 1 launch | fine for a jump that rebuilds the reader |
| remaining 1.3 s of a big-book search: content copied to the search isolate + clean-line cache built there (section_search_utils.dart) | - | next: send TransferableTypedData or build in place; needs its own measurement |
| html_link_handler:458, talmud_daf_locator:144 (pattern 1) | - | btn-toc's |
| companion sync, parallel editions, split-book parts, back/forward | by code | fine (debounced/memoized, no I/O on click) |
Tool: perf/action-probe-btn c08c19a16 — in-book search setup repaired (the toolbar click landed on the open-tabs hover card; setup now calls the button's own handler), btn-nav scenario nav_test.dart added (open nav panel, toc jump, next chapter, next segment, in-book search small/big).
Measurement notes: during after-weak the dev test suite ran pinned to cores 1-3 (the weak app is pinned to core 0; before-weak ran alone). The first after-weak attempt ended with the app exiting after 2 s before any action (exit 0, no error in its log); the retry and all 10 counted weak launches were fine. Normal runs: before and after both alone.
Files here: BODY.md, VERDICT.md, FILES.tsv, ACTIONS.tsv, nav_test.dart (scenario, also on perf/action-probe-btn c08c19a16), nav_search_content_bench_test.dart (local harness: equality + timing; never in the PR), before/after-normal.tsv, before/after-weak.tsv.
OPEN FOR QA (not proven here): equality was compared on official seforim.db books only. Personal books (user_books.db) and attached libraries were not compared (no such library in this container). By code: the reader's ranges for a personal book come from its user_books.db rows (SqliteDataProvider.getBookTextRangeFromDb); the whole-book read gives the same rows joined (DB-backed), or the FILE text for a file-backed book (readFileBackedBookText). If a file changed after import, dev's search scanned the file while the reader shows the rows; with the change the search scans exactly the lines on screen. Markdown and file-backed books whose range read returns null are loaded whole by the reader (split(getBookContent)), so they are identical by construction. QA: compare on a personal folder (txt, docx, md, a DB-backed book) and an attached DB before accepting.
OVERLAP: notes/btn-search2.md (claimed by another worker at the time of writing) lists this exact lead (contentLoader ~3093). This branch implements it; btn-search2 can take it as done and use its other leads.
