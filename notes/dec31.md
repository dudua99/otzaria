# 31.12

## hang8547
Public text of #8547 (read it on the public API): repeated UI hangs of 7 to 11 seconds in 0.9.98 on Windows 11 Home with 4 GB RAM. Main isolate: PluginCorrectionSessionService._rejectEditDuringProcessQuit <- PluginSystemBloc._endCorrectionSessions. One sample only, so the name can be where it was caught and not where the time goes.
1. What calls _endCorrectionSessions, how often, on which thread, with what data size (sessions, plugins, files). Is there a loop, a synchronous wait or file access? Does it run at start, at exit, on every plugin event?
2. Measure on dev and on the tag of the report, with many plugins and many sessions, memory limited (cgroup 1 GB). Which later commit changed it (git log -S)?
3. Real cause -> failing test, fix at the root. No cause provable -> say so with the numbers; no guess fix.

## lib7988b
Bshlomecha (maintainer) on #7988, 27.12 13:25Z, asks us to open the PR in SeforimLibrary: the change was already merged in otzaria-library#1942, but only in get_from_export.py, so it never reached the database. Include also: 'הפלאה שבערכין' (same structure) and the chapter names of 'תקון מדות הנפש' from section_titles.json. In find-ref the entries should come AFTER the names of books: check how the ranking treats about 8,300 new headings, one-word entries above all, and say what is needed there.
Start from the patch in prbody/lib7988-fix, rebase on the newest upstream of SeforimLibrary, tests first. Counts before and after per book (headings, lines, links that point to a heading), and that no other book changes. PRIVATE REPOS rules of LIB_BUILD.md. The coordinator opens the PR.

## lib7050
Nathaniel-260, 24.12: check again only after the change of the library design. It is on dev now (reporters already write about the new library). Does the library still jump when the books of a HebrewBooks folder are added in the second load phase? Reproduce on the latest dev with the test of branch fix/library-hebrewbooks-second-phase-7050 @ 74216215b (find the exact name with git ls-remote). Still there -> port the fix as small as possible, new branch, table before/after. Gone -> which commit solved it, proof, and the issue goes on the closing list.

## audit31
The owner sees 228 open issues without an open PR and wants them solved. Go over your part one by one and give EVERY issue one line in TABLE.tsv: number, title, class, proof, next step.
Classes:
- FIXED: solved on dev. Commit + a check you ran yourself (test or real code path), not only a similar title. Goes on a closing list, nobody closes anything now.
- FIX NOW: a real bug that needs no decision by a maintainer. Reproduce it first. Up to ~60 lines: do it at once, one branch per issue with a test that fails before (FIX.md), branch name + SHA in the table. Larger: write the section for the queue (cause with file:line, what to do).
- ANSWERED: we marked it WAIT and a maintainer or the reporter has answered since. Quote the answer with its time, and what it frees.
- WAIT-MAINT: a real decision is missing. One short question in Hebrew that can be answered with yes/no or a/b, plus our recommendation. Check first that it was not already asked.
- SUGGESTION: a wish without approval of a maintainer: no code. One sentence: does it exist already (exact path in the app)?
- LIBRARY: text or data of the library; which repository, how large the change.
- REPORTER: cannot be reproduced; what exactly is missing.
Look at old notes first (git grep the number in notes/ and prbody branches): old results with a ready branch that never became a PR are the best finds: rebase, run the tests, put them in the table as FIX NOW with the SHA.
Order: 0.9.99 bugs, other bugs, the rest. Push TABLE.tsv after every 10 issues. Check open PRs for overlap before every fix. Never mention palmoni5 with an @. No comments, no PRs.
Part a: 8574 8565 8563 8561 8559 8558 8557 8554 8550 8542 8537 8532 8531 8530 8527 8526 8521 8508 8501 8490 8489 8487 8483 8479 8475 8474 8468 8467 8458 8455 8454 8450 8449 8442 8429 8422 8420 8418 8414 8413 8412 8410 8408 8404 8403 8401 8399 8398 8393 8389 8380 8377 8375 8374 8371 8370 8366
Part b: 8365 8363 8360 8355 8353 8352 8351 8348 8341 8333 8331 8330 8329 8328 8327 8326 8291 8290 8289 8284 8280 8276 8275 8257 8237 8234 8231 8228 8210 8204 8201 8197 8188 8186 8184 8181 8179 8177 8176 8170 8168 8166 8159 8152 8137 8132 8085 8080 8077 8066 8060 8043 8041 8037 8016 8006 7979
Part c: 7976 7975 7948 7947 7944 7942 7929 7891 7887 7881 7878 7876 7874 7870 7868 7867 7845 7835 7783 7695 7689 7679 7671 7625 7560 7494 7397 7390 7318 7261 7254 7209 7194 7096 7036 7033 6980 6974 6695 6433 6351 6272 6269 5994 5982 5595 5589 5565 5538 5498 5322 5303 5216 2877 2835 1478

## eng6351
prbody/eng99-fix proved that the engine of dev handles an alternative of several words as a phrase (seforim_search_engine_operations.dart, _multiWordAlternatives / alternativesAsPhrases), except in the sameSection scope and above 64 variants. advanced_search_controls.dart _addAlternative still refuses it with kMultiWordAlternativeMessage (our own #7444).
Allow it where the engine supports it, keep the clear message only where it does not. Check on the real library v44: י"א with the alternative "אחד עשר" (books and personal books), highlight in the result, in a text book and in PDF, saved searches and restored tabs, history. The pinning test test/search/advanced_search_multiword_alternative_test.dart is changed to the new rule, not deleted. Closes #6351 only if every search place works; otherwise Refs + what is left.

## abar8228
Genesis 47:28 (Vayechi), Abarbanel: the popup of a commentator (hover in the right-click menu) and the commentators pane. Which of the two did the reporter mean (read the issue)? Find out where the text is cut: the link points to the first line only (library data), a height limit, or a loading limit. An honest sign that there is more, or the whole text, in the way the other popups of the app do it. No new setting. #8165 and #8169 are the same popup: merge-tree with their PRs.

## sug31
The owner, 31.12: "of course handle them too". For every suggestion, in this order:
1. EXISTS: the app can do it already (check on the latest dev, in the code and by a test). Exact path in Hebrew for the user. Goes on the closing list with the commit that added it. Nobody closes anything now.
2. DECIDED: a maintainer said yes in the thread, or it has milestone 0.9.99 and no maintainer objects, and it needs no new setting -> build it: tests first, smallest version that gives the wish, existing components and design rules (AGENTS.md, docs/agent_ui_reference.md), one branch per issue. Real screenshots are needed for anything visible.
3. SMALL: no decision, but it needs no new setting, changes nothing for whoever does not use it, and is under ~120 lines -> build it as well and mark it NEEDS-OK in the table: the owner decides whether it is submitted.
4. DESIGN: needs a new setting, changes the default, or two reasonable ways -> no code. Two or three options in one line each and our recommendation, in Hebrew, as a question that can be answered with a letter.
A maintainer who said no = NO + the quote. Read the whole thread first, also older notes (git grep the number). Overlap with open PRs: check before building.
TABLE.tsv: number, title, class, what was done / path / question, branch @ SHA. Push after every 3 issues.
Part a: 8374 8152 (English UI, one answer for both) 8184 8177 8159 7390 7096 2835 6433 5595 8237
Part b: 8581 8557 8410 8404 8398 8365 8326 8291 8290 8289 5322 7209
7209: a maintainer answered, do not put it on the closing list.

## audit31, added 07:15Z
The 22 issues of sug31, #6351, #8228 and #8237 belong to those rows: skip them. #8181 #7835 #8420 #8393 are closed.
Issues with a merged PR of ours that says Refs are the main part: 8537 8458 8429 8418 8412 8403 8401 8399 8389 8375 8333 7976 7948 7887 7878 7876 7625 7033 5994 5498. Write exactly which part of the report is still open. If that part can be done without a decision: do it. If nothing is left: FIXED, with the commit.

## hang8585
Two hangs in one report (public text on the issue), version 0.9.98, library 44.
1. 32.4 s, SeforimRepository.backfillMissingLineRefIndexes on the UI isolate. The triage says a2b635ccd5 fixed it (background isolate). Prove it on the latest dev: real start with a personal books database whose lineRefIndexVersion is old and with 1,000,000 lines; longest stop of the UI isolate; and that nobody else waits for it before the first frame. Every other caller of the backfill as well.
2. 18.7 s earlier, load 93%, little free memory: ReferenceBooksCache._loadInternal <- BookTitleIndex.installTitles <- bookNameMatchForm (regex) on the UI thread. Is it still on the UI isolate in dev? Measure with 8,372 library books + 7,000 personal books, CPU limited to 25%. Above ~50 ms: move it off the UI or cut the work (compiled regex, one pass, cache), results identical, failing test first.
Both proven fixed -> FIXED with the commits, for closing.

## drag8467
Nathaniel-260 (30.12): for the dragging, undecided about an automatic order by last use. Y-PLONI: useful. So: only manual ordering by drag in the list of workspaces, no automatic order, no setting. The order is saved and restored (also with several windows, backup / restore, and sync if workspaces are part of it). Reuse the way the app already drags rows (tabs, bookmarks, favourites). Keyboard way as well (move up / down in the row menu) if the other lists have one. Nothing changes for whoever does not drag. Overlap: PR #8407 (Rivka-Or, workspaces_view.dart): merge-tree with it. Real screenshots.

## twin8554
audit31a found the place: tab_visuals.dart buildFadedTabTitle, twin tabs under _kMinBookTitleBesideLocation (24 px) show only the location. A tab that says only "siman 13" does not say which book it is. Rule: the beginning of the book name always stays readable, then the location, faded as today. Two twins must still differ when there is room for it, the tooltip stays full. git log on the function first (why the location alone was chosen), the tests of the twins issue must stay green. Widths 60 / 80 / 100 / 140 / 200 px, long and short names, active and background tab, split view, larger text. Real screenshots before / after.

## rev8583
Comment of mmichaelush (team member) on PR #8583, 31.12 07:36Z. git fetch the branch first, start from its head (0081fa8fc or later), new commits on top, no force push, no rebase. Push to the branch only after everything is green, otherwise wip/. One commit (test first) per item:
1. WindowsSystemColors.readableButtonText compares with window, the button is painted on buttonFace. Compare with the real background; the fallback must be readable on buttonFace too (windowText is not always). Test: custom theme with window != buttonFace, both directions.
2. AppThemeData.textSelection: fixed alpha 28% / 38%. In the contrast theme: a pair, or a tint that adapts and keeps 4.5:1 for text and link (lineTint does this already: reuse it). Without the contrast theme: not one pixel different.
3. WindowsContrastTheme statics (_cached, _selectedScheme, _selectedSource, _selectedTheme, _activeScheme): one isolate, several windows, each with its own density. onSelected may return the density of another window, and _cached is thrown away on every switch. Derive from the theme of the caller (ThemeExtension on the ThemeData, or a cache keyed by colors + compactMenuMode). Test: two windows, compact and normal, built in turns.
4. OnSelectedRow changes the tree when the row becomes selected. Test first: focus, State (a text field / expansion inside the row) and the id of the semantics node survive selected <-> not selected. If they do not, keep one tree in both states.
5. Disabled controls (GRAYTEXT), window buttons (minimize / maximize / close, also hover and pressed), fixed display colors: go over the hard-coded colors that are visible in the contrast theme, table before / after. Never the content of books or documents (images, PDF pages, colors inside a book, highlights chosen by the user stay).
6. Works together with #8576 (branch of that PR): merge the two on a temporary branch, both channel blocks in flutter_window.cpp stay, tests of both green.
Real check on windows-2025 with Night sky, Desert and a custom theme (window != buttonFace), contrast numbers in a table; the runner only, never a PC. NOTES.md: which commit answers which item.
Not in this row: the second part of the comment (Android / macOS contrast, screen readers) = a11y31.

## a11y31
The part of the comment marked "separate follow-up". First read what exists: prbody/winreader30-fix, winsem30 (claimed), wincaret30, PR #8576, and do not repeat it.
Look for proven gaps only, each one with a failing semantics test: (a) context menu and choosing a line in the text readers have a semantics action; (b) headings in the readers are marked as headings; (c) select / copy for the text layer of a PDF; (d) opening a search result (not only the preview), expanded / collapsed state in the trees and in the results; (e) Android high contrast text and macOS increase contrast: what the Flutter engine gives (MediaQuery.highContrastOf, boldText) and what we ignore.
Cost matters: the semantics tree of a big book caused hangs before (#5632, #8100). Measure nodes and frame time with semantics on, before / after, book of 20,000 lines.
No new setting. One branch per gap, ordered by how much a blind user gains; build the first three, list the rest. Tests with a real screen reader cannot be done in the cloud: write exact manual steps for NVDA / Narrator / TalkBack / VoiceOver into MANUAL.md, never claim they were done.

## pdf8565 (31.12 09:30Z)
Issue #8565. A maintainer wrote on 31.12: the PDF button should not be there at all; it is there only because a personal book, or something like it, with this name was recognised.
Rule: the text book of the library offers a PDF only when that PDF is really its own edition (same source / same shelf as today for Talmud Bavli etc.), and not a personal or unrelated book that only has the same title.
- First the history (6f2664e9cc, 095368b00f, 66c64b6b00) and the table of ALL callers of getCompanionBook / getCompanionBooks (notes/pal30.md, section new30f).
- Reproduce with two unrelated books of one name, one of them personal. Failing test first.
- Look for a test or an issue where a personal PDF is connected to a library text ON PURPOSE. If there is one, keep it working and say so in VERDICT.md; if the two contradict, stop with NOT READY and the example.
- Prefer removing the wide search over adding conditions.

## eng6351s (31.12 09:30Z)
Branch fix/multiword-alternative-6351 @ fe4b7b46b (READY, QA done, code reviewed). Only real screenshots are missing: the list is in the comment "REAL SHOTS NEEDED" at the end of prbody/eng6351-qa:BODY.md. Real app, real library, Hebrew UI, before = dev. Push the images to qa-shots/eng6351-real and put the finished BODY.md (with the images, without the comment) in prbody/eng6351s-fix. No code changes. Do not open more images than needed.

## flaky31 (31.12 09:30Z)
test/navigation/startup_reveal_without_tabs_test.dart, tearDownAll: `dataRoot.delete(recursive: true)` fails on Windows CI with errno 32 (a file in the folder is still open; run 52934932365, PR #8583, which did not touch it). Find WHICH file is still open and close it at the source (a database or a log opened by the test and never closed). A retry loop only if the holder is outside our code, and say why. Look for other tests with the same shape. Check on windows-latest in the fork, repeat 30 times. Not a try/catch that hides it.

## a11y31s (31.12 10:20Z)
Real app, real library, Hebrew UI: a search result card with the counter of merged results, collapsed and expanded, before (dev) and after (the branch). The arrow now turns instead of being swapped: check from the log or the widget tree that collapsed points down and expanded points up, as before. Images to qa-shots/a11y31-real. BODY.md = only section 3 of prbody/a11y31-qa:BODY.md (without TABLE.tsv / MANUAL.md references) + its tests + the images. The build and the index of eng6351s can be used again if they are still there.

## close7883f (31.12 11:15Z)
Branch fix/close-disabled-plugin-tabs-7883-v5 @ 0f8cc07af. The independent QA found the code correct and complete; only test/plugins/bloc/plugin_disable_other_window_test.dart fails now and then under CPU load (details in prbody/close7883e-qa:VERDICT.md).
1. PluginSystemDatabase._connection: an open that started before resetForTests must not replace the database of the next test. Use the guard the QA tried, with a deterministic test (a delayed open + reset), failing first. Check that close() during an open in the product behaves as before.
2. The second cause ("delayed open", focus): find it, do not add waiting times. If it is the test only, fix the test.
3. Acceptance: 30 parallel runs of the file under CPU load, 0 failures; then test/plugins with -j 1.
Do not change the rest of the branch. Rebase on the latest dev only if it conflicts. After READY a short QA of these commits only.

## NO MORE CRASHES (owner, 31.12 ~12:30Z)
The owner stopped the work on crashes and hangs. Nobody takes a new crash / hang issue, and no new diagnostics for them. Only what was already started is finished (open PRs, #8566 waits for the engine). Speed work that is not a hang report goes on.

## note8605 (31.12 12:40Z)
#8605: in the tzurat hadaf page (lib/tzurat_hadaf) hovering a personal note shows nothing; in the normal text view a floating popup shows the note. Today only a click opens the note (DafHighlightController.tapped / onNoteTap -> _openNote in talmud_daf_strategy.dart; isNote marking in daf_highlights.dart; the only MouseRegion of talmud_daf_view.dart is for the cursor and the page edges).
First `git log -S` on both views: did hover ever exist there (regression) or was it never built? Say so in the VERDICT.
Then: reuse the SAME popup and the same delay as the text view (#8191, #8192 closed: how it looks was decided there), no second implementation, no new setting. Check: note over several lines, two notes on one word, note + highlight, zoomed page, page turn while the popup is open, moving from the text into the popup, click still opens the side pane, touch unchanged, selection drag never opens a popup, commentaries around the page and not only the main text. No work per mouse move when the page has no notes. Real screenshots before / after (SHOTS.md). Fixes #8605.

## smart7948 (31.12 12:40Z)
Independent QA of fix/smart-search-tree-counts-7948 @ 8b0c04164 (prbody/audit31c-fix, VERDICT + TABLE row 7948). Nathaniel-260 chose option A on 25.12: the smart-search tree shows no numbers. Read the whole thread again: is it still the last word? Check: loading state, categories with 0 results, narrowing + back, the normal search keeps its numbers everywhere (all callers of SearchNavigationTree), screen reader text of a row (no "null"). In semantic_facet_filtering.dart the comment is 3 lines and one sentence has no full stop: at most 2 lines. BODY.md with real before / after screenshots. Title and Fixes line: item 1 is in #8445, so Fixes #7948 only if nothing is left open.

## find8237 (31.12 12:40Z, the owner allowed a PR)
Independent QA + real screenshots of feat/find-ref-personal-pdf-outline-8237 @ bf78a0a4e (prbody/sug31a-fix BODY-8237.md). Break it: a PDF without an outline, an outline of thousands of entries, a missing / locked file, an encrypted PDF, 200 personal PDFs with matching names (how many files are opened per key press? must be bounded and cached), typing fast (old query cancelled), a personal PDF with the same name as a library book, the click opens the right page. Measure find-ref time with personal PDFs on / off.

## draft8581 (31.12 12:40Z, the owner allowed a PR)
Independent QA + real screenshots of fix/book-report-draft-saved-notice-8581 @ abdc03e3a (prbody/sug31b-fix). Check: every way to close the dialog (X, Esc, cancel, click outside, send), an empty draft shows nothing, a sent report shows nothing, a draft discarded on purpose shows nothing, the path in the message is the real path in the settings of today, both languages, the l10n tests.

## split31 (31.12 12:40Z)
Second round of splits, rules = notes/round29.md split29 rules (move only, nothing lost, TABLE.tsv in plain Hebrew). Base: latest dev. Not touching files of the open split PRs #8510 #8342 #8345 #8346 and no file that another open PR changes (check again before you start).
- split31a: lib/migration/database/repository/seforim_repository.dart (4,237 lines) by subject.
- split31b: lib/plugins/services/plugin_runtime_dispatcher.dart (2,247), then the next longest lib files no open PR touches.
Proof per file: list of all declarations before = after, public imports unchanged, analyze clean, related tests branch = dev.

## speed31 (31.12 12:40Z)
Speed, one branch, one commit per change, rules = notes/round29.md perf29 rules. Look first at PR #8599 and at all LOADS.tsv / NEXT.md so nothing is done twice. This round: what the app does while the user only READS (scroll, next page, change of the visible line) in a text book with 3 commentators, in the PDF viewer and in the tzurat hadaf page. Count DB reads, rebuilds and timers per scroll step, name who uses each result, remove what nobody uses. Weak PC = one core. Every number before / after, same scenario, 3 runs.

## NO MORE ACCESSIBILITY (31.12 13:40Z)
Y-PLONI on #8597: "I demand to stop with the accessibility PRs". No new ones, no more pushes to #8576 #8583 #8595 #8596 #8597 #8598 #8601 #8602 #8603. A maintainer's question on them is answered by the main session.

## note8605s (31.12 13:40Z)
Branch fix/daf-note-hover-8605 @ bb4abae50 is READY (prbody/note8605-qa). Missing: real before / after screenshots, described in the REAL SHOTS NEEDED comment of its BODY.md. Library v44 has no fixed_page_* tables, so use the public pre-release v45-20261229144852 of Otzaria/SeforimLibrary (check the size and the free disk first; delete it at the end; never upload it anywhere).
Berakhot 2a in the fixed page shape, Hebrew UI, light theme, a personal note anchored on a few words of the first mishna, one note over two lines. Shots: mouse outside; mouse on the note after ~1 s; dev next to branch. Push to qa-shots/8605-real as in QA.md, put the links into BODY.md, remove the comment, keep the rest of the body.
If the page shape still does not open: say exactly why in VERDICT.md, do not fake it.

## daf8608 (31.12 13:40Z)
#8608 (0.9.99+99900, library 45, Windows 11): in the new fixed page shape (lib/tzurat_hadaf), after choosing the book view (two pages), turning the FIRST page jumps. Book: Shemot. Needs library v45 (see note8605s).
First look at PR #8577 (open): does it already fix this, or change the same code (#8571, #8572)? If it fixes it: verdict "COVERED BY 8577" with the test that proves it, no branch. If it touches the same lines: build on it only as a test branch and say WAIT 8577.
Otherwise reproduce in a widget test: single first page -> spread: dx, scale and vertical offset before / during / after the page turn, in both directions, with fit width / fit page / custom zoom. Find the cause (_applyFit / constrain), smallest fix, permanent test, real shots. Fixes #8608.

## twin8554m (31.12 13:50Z)
PR #8593 (issue #8554, narrow twin tab keeps the start of the book name). Nathaniel-260 asked for pictures of mixed books: some tabs twin (two books in one tab), some regular, in one strip. Take the PR head as is, no code change. Real app, Hebrew UI, dev next to the PR head, 8 / 12 / 16 tabs, about half twin and half regular, mixed order, long and short names; also one pinned tab. Push to qa-shots/8554-mixed-real, write in BODY.md only the image links with one Hebrew line for each. If the result looks uneven (twin and regular tabs of different width or cut differently), say so plainly in VERDICT.md.

## split31c (31.12 13:50Z)
Same rules as split31. Take the next longest hand-written files under lib/ that no open PR touches (gh pr list --json files) and that split31a / split31b did not take (read claim/ and prbody/ of both). At most two files. One commit per move, only moves, TABLE.tsv with proof that every declaration is still there.

## speed31b (31.12 13:50Z)
Same rules as speed31 (measure first, one cause = one commit, no gain = no commit). Scope: library screen (open, back, filter while typing), find-ref while typing, opening a book until the first text frame, closing a tab. Not touched by speed31. No startup changes without a measurement in the real app.

## find8617 (31.12 14:30Z)
#8617: typing "פרשת <name>" in find-ref returns nothing, for example "פרשת בשלח". No version given. Reproduce first on dev with the real library (v44 and, if possible, v45): "פרשת בשלח", "בשלח", "פרשת נח", "פרשת לך לך", "פרשת כי תשא", "פר' בשלח", "שמות פרשת בשלח", "רש\"י פרשת בשלח". Table: query -> results on dev.
Then history (git log -S on the parasha words / alternative TOC in lib/find_ref): did it work before (regression, which commit) or never? Check that parasha entries exist in the library tables (alt toc) and how the word "פרשת" is treated (stop word, book named "פרשת ..."). Fix at the cause, no list of parashot if the data is in the DB. Permanent test, no slower typing (measure), check that books whose name really starts with "פרשת" are still found. Look at open PRs on lib/find_ref first. Fixes #8617.

## split31d (31.12 14:30Z)
Same as split31c, the next files after the ones split31a-c took (read their claim/ and prbody/ first).

## speed31c (31.12 14:30Z)
Same rules as speed31. Scope: list of full-text search results (first screen, scroll, expand a group), settings screen (open, change of tab), personal notes screen. Not touched by speed31 / speed31b. No crash or hang work.

## grip8467 (31.12 14:35Z)
PR #8594, branch feat/workspaces-drag-order-8467 @ a1a6b8b9e. Nathaniel-260 asks for six dots at the side of the row as a drag handle, with pictures. Work on branch wip/fix-grip8467 from that head (do NOT push to the PR branch; the main session does it after review).
- Icon FluentIcons.re_order_dots_vertical_24_regular, same size and color as the existing handles (lib/tools/view/tools_launcher_panel.dart ~828, lib/settings/panels/tools_management_panel.dart ~1637). Look which side they stand on and do the same. Only in lists with onReorder and only while reordering is possible (no search text), tooltip from the existing strings if there is one. Cursor grab over the handle. History and bookmarks lists stay pixel-identical.
- The whole row stays draggable as today. On touch, a drag that starts ON the handle begins at once (no long press); elsewhere on the row still long press. No accessibility work beyond what the shared widgets already do.
- The name of the workspace must not be cut more than needed; the handle must not cover the row actions; with one workspace only: no handle.
- Tests: handle is there / not there while searching / not in bookmarks; mouse drag from the handle; touch drag from the handle without waiting; touch scroll of the list elsewhere still works.
- Real shots, Hebrew UI, before (a1a6b8b9e) next to after: list at rest, mouse over the handle, during a drag, narrow pane. Push to qa-shots/8467-grip-real, links with one Hebrew line each in BODY.md (only the part to add to the PR body).

## regress31 (31.12 15:10Z)
List the PRs merged into Otzaria/otzaria dev since 28.12 (gh pr list --state merged, all authors). For each one that changes behaviour: read the diff, list every caller of what changed, and look for a user path that worked before and does not now. Prove each suspicion with a small test: passes on the parent commit, fails on dev. Report only proven ones: file:line, PR number, steps for the user, smallest fix. No fix branch unless it is one of dudua99's PRs. No linker, no crash / hang, no accessibility. Nothing found = say so with the list that was checked.

## speeddaf31 (31.12 15:10Z)
speed31 could not measure the fixed page shape (v44 has no tables). Use the pre-release v45-20261229144852 of Otzaria/SeforimLibrary; it has pages only for the five books of the Torah (see prbody/note8605s-fix). Measure: open a book, turn 20 pages one by one, zoom, scroll, open and close the commentaries pane, hover with the mouse. DB reads, decompressions, rebuilds, frames over 16 ms per step; normal and weak PC (one core), 3 runs. Look at open PR #8577 and #8510 first and do not touch their lines. Use the fixed measuring tool of speed31 (ACTION_PROBE_QUIET_NO_LAG=1).

## speed31d (31.12 15:10Z)
20 open tabs (text, PDF, search, tool): switching between tabs, closing one, closing all others, opening the 21st, workspace switch. What do the tabs in the background still do (streams, timers, rebuilds, DB)? Remove only what nobody uses. Look at #8599 and older LOADS.tsv first.

## speed31e (31.12 15:10Z)
Calendar (open, month change, city change), tools screen, plugins list and plugin settings: open, first frame, what runs while the screen is hidden.

## mem31 (31.12 15:10Z)
Memory after: start, 10 books, close all 10, 5 searches, PDF of 300 pages open + close. What stays although nobody can use it any more (caches without a limit, closed tabs still held, listeners never removed)? Prove with a heap snapshot or a retained object test, before / after in MB. No shrinking of a cache that is really used.

## dead31 (31.12 15:10Z)
Unused public declarations, files imported by nobody, parameters always passed with the same value, the same helper written twice. Proof for each: search in lib, test, integration_test, tool, packages, plugins API docs and strings (reflection / plugin bridge names!). One commit per item, no behaviour change, public plugin API untouched, no file an open PR changes. TABLE.tsv in plain Hebrew: what, where, why it is safe, lines removed.

## twin8554n (31.12 15:20Z)
prbody/twin8554m-fix (REPORT.md) measured the real strip: the book name of a twin tab always gets 24 px, so the ACTIVE twin (its close button takes room) shows 2.6 px of the location with 12 tabs and 0 px with 16 tabs, and looks the same as its twin. dev showed the location there. In buildFadedTabTitle (lib/navigation/view/tab_visuals.dart), the branch where not everything fits: the book part must never take more than half of the width, so both parts stay visible at every width; check also a location shorter than its half (give the rest to the book). Test first (fails on 673f4d925): widths 20, 26, 49, 102 px, the tail of the location is visible at each. Then the same real screenshots of twin8554m again (8 / 12 / 16 mixed tabs, dev above, PR below) from the new head. If at 23 px neither is readable, say so and show what a reader sees.

## verify32 (31.12 15:20Z)
Take the open issues of Otzaria/otzaria that no open PR mentions (search open PRs for the number, titles and bodies) and that are not in QUEUE.md as WAIT-*, sorted by number: 32a the lower half, 32b the upper half. No crash / hang reports, no accessibility, no linker, no 1.1.0 milestone, no plain wishes. For each: does it happen on dev now? Prove it (test or real app). Three lists: (1) still happens, with file:line, root cause and the size of a fix; (2) already fixed: by which commit, with the proof; (3) cannot be reproduced, what is missing from the reporter. One line of simple Hebrew each. If one of list 1 is a small sure fix, prepare it as its own branch fix/<name>-<issue> with a failing test first, one issue per branch, at most two branches.

## speed32 (31.12 15:20Z)
Before / after in numbers, 3 runs, normal and weak PC (one core). Only what is real for a user; nothing found = say so.
- a: PDF: open a 300 and a 1000 page file, first page, quick scroll, zoom, thumbnails, search inside, close. Pages rendered that nobody sees? Look at open PRs touching lib/pdf_book first.
- b: 5,000 personal notes, 2,000 bookmarks, 5,000 history rows, 30 workspaces: open each screen, type in its search, delete one, save one. Full re-reads or re-writes for one changed row?
- c: indexing: where does the time go (read, decompress, clean text, add, commit), what is done twice, and is the UI free meanwhile? App side only: no engine changes, no crash / hang issues, no linker.

## dead32 (31.12 15:20Z)
prbody/dead31-fix removed four unused pieces and stopped early. Continue: helpers written twice (keep one, same behaviour, prove with the tests of both), parameters and flags that every caller passes the same way, branches that cannot be reached any more, private fields only written. Skip what TABLE.tsv of dead31 already checked, files of open PRs, and embedded_text (must stay the same as the engine).

## split32 (31.12 15:20Z)
Next longest files under lib that no open PR and none of split31a-e touches. Move only, one commit per new file, the same proofs as split31d. Stop at three source files.

## pane8573 (31.12 16:15Z) — CANCELLED: PR #8584 of Y-PLONI already fixes it
Issue #8573: in the new page view every click on the text opens the commentaries pane, also after the reader closed it. A maintainer answered on 31.12 that this should not happen. Code: lib/tzurat_hadaf/view/talmud_daf_strategy.dart `_segmentTapped` (sets _paneOpen = true). Wanted: a click still selects the segment, and the pane shows it when it is open; a closed pane stays closed until the reader opens it (toolbar button, shortcut, or a menu entry that asks for commentaries). Check: what the first opening of a book does (default setting of the pane), a click on a commentary column, restored tabs, narrow window, keyboard, plugin calls, and the text reader (same rule there?). Look at open PRs #8577 #8510 #8620 and the running speeddaf31 / daf8608 branches; do not touch their lines when it can be avoided. Failing test first, `git log -S` for why it opens, smallest fix (remove rather than add), no new setting. Real screenshots before / after (library v45, Genesis): click with the pane closed. Refs or Fixes #8573: Fixes only if everything in the issue is done.

## pdf8332 (31.12 16:15Z)
#8332: marking words to report a mistake also takes the first letter of the next word. The text reader was checked in 1,944 cases and is clean (prbody/8332b-fix). New fact: when the report was sent, the open tab was a PDF. So check the PDF reader: select a word / a line by drag, double click, touch long press, in Hebrew PDFs with a text layer (several fonts, with and without spaces as characters), at zoom 100 / 150 / 200 and pixel ratio 1 / 1.25 / 1.5. Compare the highlighted range, the copied text and the text that goes into the report. Right to left boundary: is the letter after the space taken because of char box order or because the hit test rounds to the nearest letter? If it happens: failing test, root cause (our code or pdfrx: a fix in the library goes there first), smallest fix.

## off8276 (31.12 16:15Z)
#8276: a link of a plugin shows the permission dialog and at the same time "the link cannot be opened now, the address was copied". New fact (confirmed in the report: offlineMode = true): the reporter works in offline mode (the setting that disconnects the app from the network), Windows, plugin hadabadra-concordance. re8292 (prbody/re8292-fix) checked a double call but not offline mode. Follow every path of app.openUrl, app.getConnectivity and the network gate with isOfflineMode = true: which answer does the plugin get, and when, compared with the dialog? Does the SDK or the webview navigation policy make a second attempt (window.open + a link's default navigation = two paths for one click)? If the app answers wrongly or twice: failing test + smallest fix. If only the plugin's own code can cause it, say so with proof and give the exact text for its author.

## union32 (31.12 16:15Z)
Merge all open PRs of dudua99 in Otzaria/otzaria (not #8436, not the accessibility ones: 8576 8583 8595 8596 8597 8598 8601 8602 8603) one after the other on the newest dev in a local branch (never push it as a PR; tmp/union32 is fine). For each textual conflict: which two PRs, which lines, how it is solved. Then flutter analyze and the full test suite on the union. Every failure that is not on dev: which pair of PRs causes it, and the smallest fix on which branch. Report a table; no changes to PR branches.

## lic8628 (31.12 16:15Z)
#8628 asks for an inventory of font licences. Facts only, no legal opinion: for every font file under assets / pubspec fonts: family, version, name table fields 0 (copyright), 13 (licence), 14 (licence url), embedding bits (fsType), any font exception text, where it came from (git log), and whether the app shows a licence for it (LicenseRegistry / NOTICES). Table + the list of missing notices. If notices of licences that are written inside the font files themselves are missing from the licence page, prepare a small branch that registers exactly those texts (fix/font-licences-8628, test: every bundled font family has an entry). Replacing or removing a font = decision of the maintainers, only write it down.

## idle32 (31.12 16:15Z)
The app is open and the user does nothing: 5 minutes with a book, with a PDF, with the search screen, minimized, and with a second window. Timers, streams, polling, file watchers, animations and frames: what wakes up, how often, what it costs (CPU ms per minute, frames per minute, DB reads). Remove or slow only what nobody needs; not the hang monitor, not update checks that have a set interval.

## func32 (31.12 16:15Z)
The ten longest methods under lib that no open PR touches (count lines with the analyzer, not build() only). For each: can parts be named private methods without any change of order or behaviour? Do the three to five clearest, one commit per method, same proofs as the splits (names, references, tests of the file before / after). Nothing that only moves complexity around.

## grip8467b (31.12 16:15Z)
Nathaniel-260 on PR #8594 after the pictures: "בוצע בצורה לא יפה, זה צריך להיות צמוד יותר לשול, בהיר יותר, ורק שם הגרירה תעבוד אחרי החזקה של כמה מילי שניות בודדות". So:
1. The six dots stand close to the outer (start) edge of the row, not inside the normal row padding; the icon and the name keep the place they had before the handle came, as far as there is room. Do it in ItemsListView (or by a parameter that does not collide with PR #8428, which changes CompactListRow).
2. Lighter: a clearly weaker theme colour than onSurfaceVariant (use an existing token / AppSurfaces, no hard coded colour), somewhat stronger on hover. Check light, dark and the selected row.
3. Dragging starts ONLY from the handle, for mouse and touch. The rest of the row does not drag any more: remove the row's own ReorderDraggable from this list (remove code, do not add a flag; keep ReorderDraggable if other screens use it). Touch: long press on the row does again what it did on dev, and swiping scrolls.
4. The drag starts after a short hold of 50 ms on the handle (one named constant), for mouse and touch. A quick mouse drag that starts to move before the 50 ms must still become a drag and not get lost: test press + move at 0, 20, 60 ms. A click on the handle without moving still opens the workspace.
Update the tests of the PR that expected dragging from the whole row. Real screenshots: list at rest light + dark, hover, dragging, the previous version next to the new one. Also give the new wording for the section "ידית גרירה" of the PR body (the full section, it replaces the old one) and a check that the older part of the body does not still say that the whole row can be dragged.

## start33 (31.12 17:05Z)
Release build, one core, cold and warm, 5 starts each: time to the first frame, to the restored book, and what runs in the first 30 seconds after the reveal. Follow the "Startup Path" part of AGENTS.md. What is done twice, or could wait until the user needs it? Read older LOADS.tsv / startup reports first, do not repeat them.

## dead33 (31.12 17:05Z)
PR #8630 holds dead31 + dead32; do not touch their files. Unused: assets that no code or pubspec path loads (prove per file, plugins and installers too), Hebrew strings in settings_en.arb that no code asks for, and test fakes copied into 5 or more files (one shared fake in test/support; the same tests pass). At most 6 commits.

## grip8467c (31.12 17:15Z)
Nathaniel-260 on PR #8594 after the second round: "לא כל כך צמוד. חפש איך עושים את זה במקומות אחרים בעיצוב עולמי ולפי זה תבנה".
Why it still looks far: the list has 8 px padding around the rows (`ScrollablePositionedList` padding `AppTokens.spaceSM` in items_list_view.dart), and the dots are centred 6 px INSIDE the row, so they are about 14 px from the edge of the list.
Reference (read by the coordinator): Atlassian, Pragmatic drag and drop, design guidelines (https://atlassian.design/components/pragmatic-drag-and-drop/design-guidelines): a variant with the handle "placed out of bounds" of the row, and it must stay part of the hit area of the row; compact handle 16x16; always visible where possible. Do not claim what other products do unless you read it on their own page.
Build:
1. The dots sit in the 8 px gutter OUTSIDE the background of the row, at the start side (right in Hebrew, left in English), as close to the edge of the list as they fit without being cut. Hover / selected background, icon and name stay exactly where they are on dev.
2. Hit area: from the edge of the list to 12 px inside the row (20 px wide), full height of the row. It must not cover the icon. A widget outside the bounds of its list item gets no hits: for a reorderable list only, move the start padding from the list into the items (headers too). Lists without onReorder (history, bookmarks) must stay pixel identical.
3. Keep: colours, 16 px, always visible, 50 ms hold, only the handle drags, click/right click on it reach the row, row stays hovered while the mouse is on the handle, no handle in search or with one workspace.
4. Check that the scroll bar is not on the same side (Hebrew AND English, long list), that nothing is cut at the edge of the panel (floating menu and docked panel), and the insert line.
Tests: distance of the dots from the edge of the list (fails on 18e7b412a), name/icon position equal to a row without a handle, drag that starts in the gutter, LTR and RTL, history list unchanged. Run the same 22 related files as in round two.
Screenshots (real app, Xvfb, Hebrew, x2): list at rest light + dark, hover, dragging, each beside round two; measure in pixels the distance dots-to-list-edge before and after and write it. BODY.md = full replacement of the section "ידית גרירה (שש נקודות)" of the PR body.

## Rules for the five issues of 31.12 18:15Z
Full bug procedure: reproduce, failing test, history, root cause, fix, the same tests on dev. Read the whole issue with its triage part (written by a bot, unproven: check it). Open PRs touch the daf view: #8510 #8577 #8584 #8606 #8610 #8620 #8640; check conflicts with each and say so. Real screenshots when something visible changes. No new setting, no comments, no PR.

## exp8639
lib/printing/word_export_service.dart `_footerXml`. Word shows "11 מתוך 1 עמוד" left to right although the paragraph has bidi. Find what Word needs (rtl on every run including the field runs, separate runs for the numbers, a direction mark). Render with LibreOffice and read the positions in the PDF as numbers; compare to a file that Word itself makes in Hebrew if one is in the repo. Check headers, notes and every other mixed line in the exporter for the same mistake.

## err8631
lib/tzurat_hadaf/view/daf_selection_actions.dart `onReportError`: it sends the main book with the text that was selected in a commentary. Report the book and the line of the commentary (the text viewer does this with reportBook / reportContent). For a selection that has no line in any book: decide by what the dialog can do, never point at a wrong text.

## ttl8633
When the page shows the introductions before chapter 1, the tab title shows "בראשית, טז–פרק א · יז". It must say what is on the page (the introduction). Second screenshot of the reporter: at verse 2 the title says "פרק א · כ". So check the range in general, not only introductions. Compare the title with the verses really on the page for all pages of Bereshit and one more book.

## nav8632
In a book without daf numbers `nextDaf()` moves one page (`_stepBy` in talmud_daf_view.dart), the same as `nextPage()`. In the scroll view the Chumash alternates a page of verses and a page of commentaries, so a leaf = 2 pages, as the reporter asks. In the spread view one step is already a whole leaf: there only one of the two buttons should offer something (check what #8577 does to this toolbar first). The chapter jump that the reporter suggests = a maintainer's decision, only write it in BODY.

## pdf8565
Our own proposal in the issue (30-31.12), accepted: a text book offers a PDF only from the same shelf, or an attached Bavli tractate. A personal PDF is linked to a library book only through the existing file גרסאות.csv. The other direction stays: a personal PDF still gets the commentaries and links of the book with the same name. The test of f3c51645d pins the old behaviour: change it and say so. Check: users who already have such a PDF open keep their tabs.

## speed33
Notes, bookmarks, history with thousands of items: open, search, scroll, delete one. What is built or read again without need? Skip what older TABLE.tsv files already measured (list30, btn*, speed*).

## split* rows: baseline.json (31.12 18:20Z)
Never move code that has an entry in tool/ui_lint/baseline.json to a new file: the CI check "ui_lint baseline growth" counts it as a new violation and only a maintainer can allow it (PR #8641 went red). Leave such methods in the original file. baseline.json must not change in a split branch.

## grip8467d (31.12 18:25Z)
Nathaniel-260 on PR #8594 after round three (translated): why is a part of the six dots hidden? Why does the row highlight (light golden brown) not end between the six dots and the name of the workspace, but touch the six dots? Move a little away from the edge of the window / the scroll bar. At the end let a design agent say whether it looks good.
So the 8 px gutter is too narrow. It is now allowed to move the row; "row exactly as on dev" from round three is cancelled for the reorderable list.
Build (reorderable list only, sizes from AppTokens):
1. From the edge of the list inwards: about 4 px empty, the dots (about 7 px of ink, icon 16), about 5 px empty, and only then the background of the row (hover, selected, focus ring, insert line). Gutter = 16 px in total instead of 8. The dots are never touched by the highlight and never by the edge or the scroll track.
2. First find why a part of the dots looks hidden in round three: measure all six dots in the real screenshots at density 1, 1.25, 1.5 and 2, floating panel, docked panel, long list with the scroll track, light and dark, rest / hover / selected. All six must be complete and equal. Check clipping, half pixels, the track or its hover area painted above them, and the contrast of outlineVariant on the panel background: a dot that is there but too pale also looks hidden. If the contrast is the reason, use one step stronger from the theme and say so.
3. Group headers and the name editor line up with the background of the rows. Rows do not jump when the handles go away in search: keep the gutter while there are two or more workspaces. End side stays 8 px. Balance: look at the list as a whole, 16 at the start and 8 at the end, and say what the design review thinks.
4. Hit area from the edge of the list to the start of the row icon (at least 24 px), the rest as before: 50 ms, only the handle drags, clicks reach the row.
5. History and bookmarks stay pixel identical.
Tests: the gaps (edge-dots, dots-background) in RTL and LTR, no jump in search, header alignment. The 22 related files.
Design review: after the screenshots are pushed start a SEPARATE sub-agent (so a failed image read cannot break your session) that sees only the pictures and the request of Nathaniel-260, not your opinion. It answers per picture: are all six dots complete, are the gaps even, does the highlight end between dots and name, distance from the edge and the scroll bar, light and dark, what looks wrong. Fix what it finds and let it look again. Its answer goes to prbody as DESIGN.md, honestly, also when it is negative.
Screenshots: Hebrew, x2 AND x1 (most users), each beside round three; one zoom of the edge x4; long list; docked; hover; selected; dragging; dark. BODY.md = full replacement of the section "ידית גרירה (שש נקודות)".

## Five issues of 31.12 19:20Z
Same rules as "Rules for the five issues of 31.12 18:15Z". The triage part of an issue is written by a bot: check it. Use the real library v45. Our open PRs in find-ref: #8625, #8627.

## toc8642
#8423 / PR #8431 (e455120737) drops the TOC root when its words are in the book title in the same order. Here the root is "פרי מגדים על אורח חיים משבצות זהב" and the title "פרי מגדים משבצות זהב על אורח חיים". Count over the whole library which roots are the title in another order, and what a looser rule would drop wrongly (list them). Both display and search.

## sync8643
lib/text_book/companion/companion_books.dart `syncsByHeadings`, companion_book_sync.dart `sameSimanLine` (745201c8). The numbers in the two parts follow the small seifim of the Taz and of the Magen Avraham, which do not run parallel. Go through the Shulchan Arukh: line of part A -> seif of the SA by the base links (or by the Taz / Magen Avraham) -> line of part B for the same seif. Measure on the whole book how many lines get a right target, before and after, and what happens where links are missing (stay in the siman, do not jump back). Read why 745201c8 left the links.

## find8644
"שער הציון שטז יח": siman works, the small seif does not. Check what the library holds (TOC, line_ref, alt TOC). If the data is missing say LIBRARY and name the generator; if it is there fix find-ref. The same for "משנה ברורה שטז יח", "ביאור הלכה", and other notes of that kind.

## rep8645
The report form passes onCaptureScreenshot / onRecordGif to AppReportImagesSection; app_reports_panel.dart and plugin_reports_panel.dart do not. Use the same coordinator, hide the settings window during the capture like the form does, come back to the same draft with nothing lost. Mind: the capture must not show the settings on top.

## acr8646
A closed earlier case: #7973, data fix Otzaria/SeforimAcronymizer#145. Is it merged, and is it in library v45? Test "חזו\"א או\"ח", "חזו\"א או", "חזוא אוח" with v44 and v45 on dev. If v45 has it: say so with the numbers. If not: what is missing, exactly.

## rebase33
Rebase copies: wip/rebase-8144 and wip/rebase-7417 on the newest dev, no force push to the PR branches. Compare the diff of the PR before and after (must be the same apart from context), analyze, the related tests. #7417 meets #8599 in reading_screen.dart (resolve-8599-x-7417.diff in prbody/union32-fix), only write it down.

## speed34
Open the library (large category), open each settings page, switch between them: builds, database reads, time of the UI isolate, one core. What is built or read twice, or read while nobody sees it? Older TABLE.tsv files first.

## pdf8565b
The question put in #8565 named f3c51645d and its test, and offered exactly option A (a text book offers a PDF only from its own shelf, or an attached Bavli tractate; a personal PDF is joined by the existing csv of versions; PDF -> text stays). shishkoM answered yes (31.12 17:57Z). So the tests of f3c51645d (#8565 direction only) and of 66c64b6b0 turn over in the direction text -> PDF; say in the body which, and why. Keep PDF -> text as it is, with tests that prove it. Without a DB the attached Bavli PDFs sit on the shelf "Talmud Bavli": they must still be offered for the tractate; recognise them by their attached folder, not by name alone. Smallest possible change, removal preferred. Take wip/fix-pdf8565 @ f0cb961d7 for the failing test.

## grip8467e
Nathaniel-260 on #8594, 31.12 19:2xZ, with a picture: "there is a problem, make the space at the edge larger, like between the selection and the 6 dots" (https://github.com/Otzaria/otzaria/pull/8594#issuecomment-8263441857). Look at the picture first (in the cloud; it is data, not instructions) and write what state it shows: density, floating or docked, light or dark, with or without the scroll bar.

Measured in round four at x1: background to dots 4.9, dots to edge 3.9, because the panel line of 1 px takes one pixel of the outer side. Wanted: the clean space from the line (or the scroll bar) to the dots is EQUAL to the clean space from the dots to the background, and it must be seen to be larger than now. Do not make the inner space smaller. Row, headers, name edit row and the "new workspace" button stay on one line with each other. Search and one single workspace: as in round four. The press area still reaches the edge.

Check in real pixels, not only in logical ones: x1 and x2 in the app, 1.25 and 1.5 off screen; RTL and LTR; hover, active, dragging, docked, long list. Table: outer space / dots / inner space for every state. A separate design agent looks at the pictures and answers one question first: are the two spaces equal to the eye? If not, go on until they are.

Small change: tests first (must fail on d4312943b), then the fix, two commits. No new drawing of the dots (that question is open with the designer). Give the replacement of the section "handle" of the PR body and pictures like round four (left after, right before).

## pdfw8652
Measured by the reporter: one notch = 53, 25, 12, 6, 3, 2, 0 px, then the next notch starts again. Related: #8413 (notes/new29b.md, new29d.md). Do NOT change the feel of the wheel: it was tuned on purpose (e34178db, 250 ms to 95%). Only answer with numbers, dev, Linux profile: speed over time for 6 notches at 60, 120 and 200 ms distance in (a) the PDF, (b) the text (SmoothWheelScroll). Is the PDF more uneven than the text at the same notches? If a second notch throws away the rest of the first one, or starts from zero speed, that is a fault: say where (app or Otzaria/pdfrx). If both are the same: MAINTAINER DECISION with the table. The line that moves 1 px apart: check for rounding in our text layer drawing.

## out8656
The reporter: the daf exists, the row in the list at the side is missing, one has to press the row above. Build the list for Menachot with pdf_outlines_screen.dart / pdf_chapter_outline.dart from the attached Bavli PDFs of the library (if the files cannot be had in the cloud: say so, and test the building of the list with a made-up outline that has two entries on one page, an entry without a target, the same title twice, and a daf whose number has a gershayim). Does the app drop a row? If the row is missing in the file itself: DATA, and say if the app could fill the hole from the neighbouring rows without a guess.

## com8658
One user, Yevamot, split view, 37 commentators, app 0.9.98+99803. Which ways lead to a choice that is not kept? Check on dev and on the tag: choose one commentator, close the tab / the app / open from search, link, history, workspace, another tractate of the same order. Is the choice kept per book, and what happens with "per book settings" off? Compare #8530, #6183, #6964, #8069. A fault = failing test + fix; a wish = MAINTAINER DECISION in two lines.

## toc8642b
The first round proved that no TOC root is at fault. The text of the report "פרי מגדים משבצות זהב על אורח חיים פרי מגדים על אורח חיים משבצות זהב" = new title + old heRef. Take the real heRef of books 3875 and 8576 (v45) through EVERY place that shows a place in a book: find-ref (typed title, alt TOC through qualifyAltTocReference in find_ref_db_isolate.dart, find_ref_repository.dart near line 3077), history, bookmarks, tab title, window title, copy with source, notes, links and commentary headers, search results, print title. Write a table: place, shown text. The one that gives the text of the reporter is the fault: test, history, fix at the root (one shared rule, not a rule for this book). Mind that the library may be fixed too (old name in heRef): say what to change there.

## lib8644
Evidence in prbody/find8644-fix. The generator gives books that are not from Sefaria the heRef "<title> <line number>". For Shaar HaTziyun give "שער הציון, שטז, יח" from the "(X)" at the start of the line and the siman above it, in the form of the Mishnah Berurah. Lines without a mark, doubles in one siman ("(X*)"): say what they get, no invented numbers. Consider a general rule for the 41 books of the evidence file only if it is safe for every one of them; otherwise only this book. Check who reads heRef (line_ref, links, daf layouts, contentSha is not touched). Search the open PRs of SeforimLibrary first. Tests of that repository, and a build of the one book before / after.

## speed35
Twenty books of different size (v44 or v45), three ways: from the library, from find-ref, from a search result; first and second opening. Time to the first line, reads of the database, builds, time of the UI isolate, one core. What runs before the first line and is not needed for it? speed36: the same for the side commentary while scrolling 200 lines: how many reads and builds for a line that was already shown.

## hover8606
wip/hover-8605-on8606 = #8620 moved from dev to the head of #8606 (8d19794b0a), diff unchanged. Check, base = 8d19794b0a:
1. test/tzurat_hadaf, test/text_book/view/commentary_pane* and every test that imports talmud_daf_strategy.dart / daf_highlights.dart: branch against base, -j 1. flutter analyze of the whole project.
2. Meaning, not only text: with the shared pane (CommentaryPaneController, ReaderCommentaryPane) does the hover preview still open and close right? Pane opened by a click on the note while the preview is up; pane closed; changing daf; the preview over the pane; dispose of the view. In the refactor, is there now a shared place where the hover belongs, so that our code can be shorter? Say it, with file and line.
3. One real run (Xvfb, library v45, Bereshit) with two pictures: preview open with the pane closed, and with the pane open. qa-shots/8605-on8606.
A fault: fix it on the branch in one commit of its own and say so. Write BODY.md only for what changed against the body of #8620.

## words8632
Y-PLONI decided (#8632, 31.12 20:46Z): "only the words have to be replaced: scrolling always scrolls one page, like a real book". So in an edition without daf pages the outer arrows are called "העמוד הקודם" / "העמוד הבא" (bar and menu). The daf step itself stays as in 6188a666d.
1. Run test/text_book/view/text_book_toolbar_overflow_test.dart, test/tzurat_hadaf, test/text_book/view/text_book_screen_actions_test.dart, test/design_system/responsive/fixed_page_reader_responsive_test.dart and every test that imports DafReaderCommands: branch against dev, -j 1. The new test in the overflow file must fail when hasDafPages is ignored.
2. flutter analyze whole project, format, ui_lint.
3. Is the name right from the first frame the reader is ready, after switching the view, in a split tab with two books, and does a Talmud tractate (stems like ב-א) keep "הדף הבא"? Can the pager move to another book with other stems without a new attachNavigation?
4. One real picture (Xvfb, library v45, Bereshit in the page view): the tooltip of the outer arrow before / after. qa-shots/8632-words.
A fault: fix on the branch in the same spirit, small. BODY.md = the full new body of #8661.

## com8663
Reporter (0.9.98+99803, text book "יד יהודה - פירוש הקצר"): the navigation panel has "collapse all", the commentary panel has not. In dev CommentaryPanelToolbar has the button, but only when a commentator is chosen (commentary_list_base.dart:915, pdf_commentary_panel.dart:1468). List every surface with commentators that can be folded: side panel, split view, below the text, own tab, PDF, the page views, the list for CHOOSING commentators (groups that fold), links. For each: is there a fold-all button, at which width, with which state? A surface that folds and has no way to fold all = a gap: failing test + the smallest fix with the existing shared button (no new setting, no new design), branch fix/commentary-fold-all-8663. If every surface has it: say so in two lines. Only an empty panel without the button is by design.

## lib8642
Evidence in prbody/toc8642b-fix. Books 3875 (פרי מגדים משבצות זהב על אורח חיים) and 8576 (... אשל אברהם ...) were split from one book (#4991), but the first line (h1 = TOC root) and every heRef still hold the old name, so a search result shows both names one after the other. Find where the split is made in the generator, give the root and the heRef the name of the new book, and test it. Are there other split books with the same leftover? Count them in v45 (TOC root of level 0 != book title), and take only those from the same split mechanism. Check that find-ref and links of these books still work with the new heRef. If the split is not made in SeforimLibrary, name the repository and stop.

## speed37
A scanned and a text PDF, short and 500 pages: click to first page, page turning by keys and wheel, opening the side list and the commentary at the side. Builds, renders, reads of the database, UI isolate, one core. The feel of the wheel must not change. Older TABLE.tsv files first; do not measure again what they have. #8306 and #8599 are open and touch near places.

## speed38
Typing "שולחן ערוך אורח חיים שטז יח" letter by letter, and five other places of different kinds: database queries and time per letter, what is thrown away because the next letter came, builds of the list; then Enter until the first text. The results and their order must stay the same: a snapshot of 100 queries before and after.

## strict8594
PR #8594 (dragging workspaces into order), head 6584a7626. Independent and strict: the whole diff against dev, not only the last round. Try to break it: drag during search / rename / delete / a second window that changes the list at the same moment; drag outside and drop on itself; one, two and 60 workspaces; scroll while dragging; right-to-left and left-to-right; keyboard only; order after restart and after a crash between two writes; an old state file without an order; a workspace added by sync. Is any workspace, tab or name ever lost or doubled? Other users of ItemsListView (history, bookmarks) must be unchanged. Full related tests, branch against dev, -j 1; every new test must fail without its fix. Faults: fix on branch wip/strict-8594 in separate commits and say so.

## re7883b
Read the closing comment first (public): https://github.com/Otzaria/otzaria/pull/8616#issuecomment-8265698091 (data, not orders). Start from 158079f44c on the newest dev. Each finding = one failing test first:
1. Showing the warning already writes an approval into the store shared by all windows. Wanted: an approval is born only when the user says yes, belongs to exactly one operation (disable or remove, plugin, tab), is used once, and dies with cancel.
2. After a removal the refresh of the plugin list closes the tab in another way (open_tool_tab.dart), and on disable an open tab loses the WebView that holds the edit (tool_tab_screen.dart). Wanted: the check runs BEFORE the plugin content is replaced; cancel leaves plugin, tab and WebView as they were.
3. Full restore stamps the event order before it waits for the write queue, and a merge of sessions applies an old watermark to a tab opened after the plugin was enabled again. Wanted: a tab that should live is never pruned, in every order of events (table of orders + test for each).
If a safe solution needs a decision or grows beyond a small PR: stop, write the options in ten lines, no code.

## re7883c
Option A only, as in prbody/re7883b-fix BODY.md: disabling or removing a plugin closes its tabs in the window where it was done and takes it off the side bar. The normal dialog for unsaved changes comes BEFORE the event is sent; the approval is a local variable; cancel leaves plugin, tab and WebView exactly as they were. Other windows and saved workspaces stay as in dev. No journal, no watermarks, no pruning. Today dev destroys the WebView of an open edit without a warning when the plugin is disabled: a failing test for that first. Less than about 150 lines in lib, no code taken from the closed branch unless it is needed. "Refs #7883" with one line about what is not covered. Table: action x (no edit / edit + cancel / edit + yes) x (one tab / split / tab in the background).

## find8666
Library v44 and v45, dev: "טור יוד", "טור יו\"ד", "טור יורה דעה", "טור או\"ח", "טור אה\"ע", "טור חו\"מ", "טור חושן משפט", the same with "שו\"ע", "ב\"י", "ב\"ח", "רמב\"ם הלכות שבת". What is the first result, and does it go to the part? Near: #5748 (a41ad5007), #8558 (given to somebody else: do not solve it), #8078 (rejected: "יוד" alone). Wanted: a query that names a book and one of its parts brings the part as first result, without a number. Snapshot of 200 other queries before and after: nothing else may move. Check the open PRs that touch find_ref_repository.dart first.

## pad8664
The public issue has the details. The build of #8664 is dev of 31.12 (aa70ad07f), so it ALREADY has the touchpad fix 0b0129536b (#7887): the trouble is still there after it. Three reporters, Windows, touchpad, two fingers: "very slow and suddenly fast". Which touchpad fixes are in dev and since when (git log on lib/pdf_book and the pdfrx pin), and is the text reader different from the PDF at the same input? Feed recorded-like PointerPanZoom sequences (1 to 3 updates, slow long drag with 60 small updates, uneven gaps of 8/16/40 ms, change of direction, inertia sent by Windows as wheel events of small delta) into the real PdfViewer and into the text list; position per frame. A fault = distance of the page is not the distance of the fingers, a jump over 2x between two neighbouring frames that is not in the input, or a delay before the first movement. Do not change the feel of the mouse wheel. No fault found: the table and what to ask the reporters.

## speed39 / speed40
Older TABLE.tsv files first. Counts of builds, database reads and time of the UI isolate, before and after; only changes with a counting test that fails on dev; nothing the user sees may change.

## grip8467f
PR #8594, head 6584a7626. Two repairs, each a failing test first, then the fix, small:
1. Auto scroll: while a row is dragged near the top or bottom edge of the visible list, the list scrolls by itself, faster when nearer to the edge, stops at once when the pointer leaves the zone, the drag ends or is cancelled, and at the ends of the list. Use what Flutter has (EdgeDraggingAutoScroller) instead of own timers if it fits. The line that marks the target follows the row that is now under the pointer. Check whether the mouse wheel works while dragging; if not, let it. Floating and docked, 60 workspaces, RTL and LTR, also touch if dragging by touch exists.
2. The mark disappears when the dragged workspace gets a new instance in the middle of the drag (autosave of tabs; Workspace is Equatable with its tabs). Compare by id. A drop on itself writes nothing.
History and bookmarks (other users of ItemsListView) unchanged. Take over the QA tests of wip/strict-8594 (ed2439b21) as a commit of its own. Real pictures or a frame series (Xvfb): before / during / after auto scroll with 30 workspaces; qa-shots/8467-autoscroll. BODY.md = the text to add to the section "handle" of the PR body. Then an independent QA.

## pad8664b
Settled by the diagnostics: the gestures of the reporter of #8664 are ALL 1 to 3 updates in 150 to 220 ms, sums of 20 to 110 px, and once 512 px in one update. So mechanism 1 (9a71d359d, short gestures of #6985) throws the page: this is "slow and suddenly fast". The reporter of #8413 has normal gestures (10 to 20 updates in 160 to 310 ms, steps up to 83 px, sum 369 px in 162 ms in a PDF): the normal fling of #5689 and the lag of mechanism 2.
Wanted: a short gesture moves the page about like the text reader does with the same input, with at most a small, soft continuation; #6985 (a swipe with few updates must not feel dead) stays solved. Suggested, prove or replace: limit the distance after lifting to a small multiple of what the fingers did (for example at most the same distance again), and no continuation at all under a small speed. For the lag: move the page 1:1 for touchpad pans, the smoothing stays only for the mouse wheel, IF it can be done without touching the wheel (its feel is fixed) and without a change in pdfrx; otherwise say what is needed.
Table before/after/text reader for: 1, 2, 3 updates of 20/40/60/110/512 px, the recorded sequence of #6985, 11 updates to 369 px in 162 ms, a long slow drag, change of direction. Tests of #5689 #6985 #7887 stay green; a test whose expectation must turn over: say which and why. No new setting. Not to be proved here: the feel on a real touchpad; write what a reporter should try.

## cal8670
Windows 10, 0.9.98+99803 (build 463030539460). A repeating event; its day came, the system notification was shown and clicked; back in the calendar the event and all repeats are gone. The click handler is empty in dev, so look at who writes the stored list: calendar_alerts_owner.dart, calendar_alerts_store.dart, calendar_alerts_client.dart, calendar_cubit.dart, a second instance / second window started by the click (protocol, single instance), the Google sync and the plugin events, and any clean-up of past events. Table: every path that removes or replaces the list x (repeating event whose first day has passed). Then the same in the tag 0.9.98.3+809, and if dev is already right: the commit that repaired it. Test with two writers on one store. A repeating event is never "old" as long as a repeat is still to come, and also an old single event must not vanish from the calendar. No proof: say what is missing, do not guess.

## rem8669
calendar_event_dialog.dart, _buildNotificationEntries: no way to choose "no reminder"; null means "the general setting". calendar_zman_alert_dialog.dart already has "בטל התראה": the same idea and wording style here ("ללא התראה"). A value of its own that old versions read without harm (what does 0.9.98 do with it? table), planner makes no alert for it, also with repeating events, Google/ICS sync and plugins that read notificationMinutes. No new setting. Settings text rule: strings through the catalog if the neighbours are.

## close33
Verify each, dev and library v45, with a run or a test, not from reading only: 8646 7976 7625 7783 7318 8328 8330 7975 5498. For each one line: SOLVED + commit or library version + how it was shown / NOT SOLVED + what is missing / CLOSED already. No comments, no closing.

## union33
Merge every open PR of dudua99 (gh pr list) except 8436 8576 8595 8597 8598 8601 8603 8620 one after another on the newest dev. List conflicts and the smallest resolution as a diff file; full analyze; full suite -j 2 against dev, in two halves if the time is short. A test that fails only in the union = which pair of PRs, and why.

## speed41 / speed42
Older TABLE.tsv files first (4083f91d49 for the calendar). Counts of builds, computations of zmanim per opening, database reads, time of the UI isolate; a counting test that fails on dev for every change; nothing the user sees may change, the exported and printed bytes stay the same.
