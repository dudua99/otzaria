# btn-search2 — search INSIDE a book, and the parts of search nobody read (24.12, coordinator)

Read notes/round24.md, notes/btn.md (section 0 QUALITY FIRST, 7, 8, 9) and prbody/btn-search-fix (VERDICT, TABLE-normal, scenarios/) first.
btn-search measured ten actions of the library search and found nothing. It read 12 of 115 files and did not touch what follows.
Base upstream/dev (8baff6110 or newer), probe perf/action-probe-btn (newest head).

## A. Search inside an open book (the most used one; measure FIRST)
lib/text_book/view/text_book_search_screen.dart, lib/text_book/utils/section_search_utils.dart, TextBookBloc._onUpdateSearchText (~2569), contentLoader
in text_book_screen.dart (~3093), the pane base widget (debounce), lib/pdf_book/view/pdf_search_screen.dart.
Actions, on a small book and on the biggest one of the library (Shulchan Aruch / Mishna Berura / a long Tanakh commentary), normal + weak:
 1. open the search pane; 2. first letter, 3. next letters (each key), 4. key → highlight in the text, 5. key → list of results,
 6. next / previous result (arrow, Enter, click) inside the same page and far away, 7. "whole words", 8. "only this section", 9. clear the field,
 10. close the pane, 11. leave the tab, come back, search again (the content cache is released when the tab goes to the background),
 12. advanced search inside the book (engine path), 13. user regex, 14. the same in a PDF book.
Split every number: debounce / loading the text / scan / state update + rebuild of the visible lines / drawing.

Already good — do NOT spend time on it: the literal scan runs in a worker isolate and keeps the cleaned lines between keys
(`_SearchWorkerHost`, `_buildCache`, `listEquals` on reload); searchMatchesInContent keeps `_cleanLinesCache` per content list.
Leads (unproven, check by measuring):
 - DONE by btn-nav (perf/in-book-search-reader-lines-btn-nav, in QA; do not repeat, measure on top of it). What is left there: ~1.3 s on an 88,183-line
   book = copying the lines to the search isolate + the first cleaning of all lines (section_search_utils.dart). Background for it: contentLoader = `splitContentLines(await repository.getBookContent(book))` (text_book_screen.dart ~3093), so the first search, and
   the first one after every return to the tab, loads and splits the whole book, although TextBookBloc may hold every line (pattern 1 in notes/btn.md).
   Use the held lines only when they are complete AND identical to what the DB gives (prove it on ≥200 books: personal, edited, external, DB);
 - confirmed: `kSearchFieldDebounce` = 250 ms (lib/widgets/navigation/search_pane_base.dart:13) is waited after EVERY key, also when the scan takes 5 ms.
   Find in `git log -S kSearchFieldDebounce` why it is 250 and what broke before. Candidate: no wait (or a short one) only while the measured previous
   scan + rebuild on THIS computer was short (e.g. < 30 ms), the full 250 ms otherwise, so a weak computer never does more work than today. Reject it if the
   list or the highlight flickers while typing, if a letter is delayed, or if the total CPU per typed word on the weak profile rises at all.
   Who else uses SearchPaneBase (PDF, commentators, notes)? One rule for all or only here, by evidence;
 - each key emits a TextBookLoaded state twice on some paths (`_syncBlocSearchTextState` in initState/didUpdateWidget, then onSearchTextChanged):
   how many visible lines and how many other panes are rebuilt per key, and how many of them did not change? Do lines without a match before
   AND after the key rebuild? (compare with the per-line comparison of perf/reader-late-passes-btn-reader2);
 - the worker keeps ONE book: two open books searched in turn rebuild the cache each time — how many ms, and how much memory would two cost?
   (weak computers: memory counts; no gain below the budget = no change);
 - next/previous result: does a jump reload or re-highlight lines that are already on screen?
The set of results, their order, the snippets, the highlighted words, the scroll position and the selection must stay byte-identical:
compare old against new for ≥200 (book, query) pairs incl. nikud, maqaf, quotes, holy names, footnotes, phrases across lines, 1-letter queries, >1000 hits.

## B. The rest of lib/search (read in full; measure what a user can press)
history menu of searches, export / print / copy / report of results, scope menu "select all / clear", saved alternatives, layout-fix banner,
regex, external results section, personal notes section, plugin results. FILES.tsv of btn-search: every row marked "no" or "partly".

## C. Background work of lib/indexing and lib/search_feedback on a weak computer
What runs by itself (without a press), when, how often, on which thread, and does it wait while the user reads or types? Idle is already measured
(prbody/btn-idle-fix: 0.07%); here: after adding a personal book / PDF, and after a search (feedback queue: files, locks, network).
The resource policy must not become more aggressive. The index content must stay identical.

Held hunks (section 9): #8046 (text_book_search_screen, pdf_search_screen, advanced_search_controls, search_dialog, search_navigation_tree,
tantivy_search_results, external/personal sections), #8072, #7916, #7528 (text_book_bloc, text_book_screen). Only the hunks they change are held, not the files.
Every single click on a result card (300 ms) = btn-click300b, not here.
Not finished in one session → write PARTIAL with the list of what is left (actions not measured, files not read). Result prbody/btn-search2-fix.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.

## HANDOVER 24.12 14:45 (the run was stopped by the 5-hour usage limit; its container is gone, only what is pushed exists)
loadSearchContent (wip 7c1cb5b6b) moved to btn-nav qa → do not finish it here; measure on top of it. Known numbers (Dart harness, normal, medians, ms):
DB read + split: בראשית 15+2, משנה ברורה 182+21, בית יוסף 634+116, מיקרופדיה תלמודית 775+134, דור המלקטים 1,322+218.
First scan: 19 / 284 / 1,231 / 1,525 / 2,592; next-key scan: 14 / 164 / 357 / 503 / 1,298.
So on big books the scan itself is the biggest part now. Look there first: first scan = cleaning every line + matching; next key = matching all cleaned lines again
although the new query extends the previous one (only lines that matched before can match, for literal single-line hits: prove it, incl. phrases across lines,
whole-word mode where a longer word is NOT a subset, and the 1,000 cap); show the first results before the whole book is scanned only if the list then does not jump.
The local scenario must wait for a NEW count text with no progress bar ('נמצאו' also appears in book text). Then parts B and C.
