# New issues 29.12 evening

Threads: notes/in/<N>.md. The triage text is a guess: prove it.

## taam8469: #8469 search results show cantillation marks in a font that has no glyphs for them
The reader falls back with AppFonts.taamimSafeStyle / taamimSafeFontFamily (lib/theme/app_fonts.dart, #1028); the search
results do not. First a failing test on dev: result with cantillation marks + a font without them. Then find EVERY place that shows text
of a book with the font of the user and does not use the fallback (regular results, semantic results, external results,
commentary search, in-book snippets, commentary pane, notes, copy/preview windows). Fix at one shared point if there is one,
not a wrapper in each screen; the highlight style must use the same family as the text next to it. A result without
cantillation marks keeps the chosen font. Count the cost for a long result list (the check runs per row). Real screenshots before / after.
Note: the results already show or hide the marks by the book settings (#2727): do not change that.

## pmg8468: #8468 "no abbreviations in the whole book" (Pri Megadim, OC), a friend with the same version and library sees them
SCOUT, no code before the answer. What can "rashei tevot" be here: (a) commentary markers in the text, (b) the abbreviation
expansion / underline of the app or a plugin, (c) headings. Check in v44 what the two books have (links, markers) and
which settings hide each candidate (global, per book, per tab), and what a stale saved setting does after an upgrade from an
older version. Result: the list of settings that give exactly this difference between two computers, and ONE short question for the
reporter in Hebrew if it is still open.

## hang8470: #8470 hang, unmount of a huge tree, book "Tur", 13 tabs
Same family as #8302 (section hang-build in notes/hang29.md: proven fixed in dev by 2605770176 + 5289d278d6 for page shape and the
regular view). Nothing to do unless a report from a build that contains them arrives. Covered by hang-build.

## groupbm8472: #8472 a group bookmark with two places in the same PDF opens only one of them
Code reading (prove it): BookmarkScreen._openGroup sends OpenOrFocusTab(navigateToPositionIfReused: true) for every item, and
TabsBloc._onOpenOrFocusTab then matches by the book only (ignoreLocation), so the second item of the same book reuses the tab that the
first item has just opened and only moves it. Test first (fails on dev): group of text A, text B, PDF p.5, same PDF p.40 -> 4 tabs,
each at its place, focus on the first. Same for two places in one TEXT book, and for two different files of one tractate (must work
already). Keep: a book that was open BEFORE the group was opened is reused and moved (once), a group opened twice does not pile up
tabs, inBackground path, last focus on the first item (that event has no navigate flag: check it lands on the right one of the two).
Look also at the other places that open a list of saved books (workspace restore, history groups, session): report only.
reuseOnlyAtSameLocation already exists in the event: prefer it to a new flag if it gives the right result. No new setting.

## wordlink8475: #8475 link with a highlight is a page long, and in Word its display name cannot be changed
SCOUT, no code before the answer. Read #5714 and PR #5717 first (same complaint, closed with "open a new one for the rest").
(1) Which part of the link is long and what is the shortest form that still finds the same text on open (first and last words +
hash / length?), old links must keep working, and what happens after a library update. Numbers for selections of 50, 500, 5000 letters.
(2) The clipboard gets plain text only. Which package that is ALREADY in pubspec can write text + HTML (<a href>) on Windows, Linux,
macOS, Android; what Word does with an address over 255 / 2083 characters. Result: one recommended minimal direction, its diff size,
and the questions that only a maintainer can answer.

## hang closures 29.12 18:09Z (palmoni5)
Closed: 8285 8286 8287 8288 8435 8441 (fixed by the mass row build fix), 8302 8470 (duplicate of 5994), 8340 7517 (memory), 8462 (fixed in
dev). Still open and ours until 31.12: 5994 8280 8375 8389 8402 8418 5498 5131.

## print8476: #8476 the print screen forgets the choices
Only the destination is saved (_destinationKey in lib/printing/view/printing_screen.dart). Remember the LAST USED choices that describe how the
user prints (font, size, commentaries on/off, margins, layout...), with the same mechanism as the destination: no new item in the settings
screen, no new dialog. NOT remembered: anything that belongs to the book (range of lines / pages, chosen commentators of another book).
List every field of the screen in BODY.md with remembered yes/no and why. A saved value that is no longer valid (font removed, value out of range)
falls back to the default of today. Side problem from the triage (a system font in the list is replaced in the PDF because only
AppFonts.fontPaths is loaded): prove it; if true it is a SEPARATE problem = separate branch, say so in the verdict.
Tests: choose, close, open = same choices; first run = the defaults of today. Check open PRs that touch lib/printing first.

## link8478: #8478 Ctrl+Enter saves the "add link" dialog in a personal note
lib/personal_notes/widgets/personal_note_link_dialog.dart. Ctrl+Enter (Cmd+Enter on macOS) from EVERY field and tab of the dialog does exactly
what the save button does, including disabled state and validation. Follow the existing pattern of personal_note_editor_dialog.dart.
Plain Enter does not change. PR #3036 rewrites personal notes: check merge-tree and keep the diff tiny.

## folder8479: #8479 delete a whole sub-folder in personal books
SCOUT, no code. What happens today for the root folder ("delete from the library": files on disk? rows in the DB? next sync?), for one book, and
for a sub-folder. What a sub-folder delete can mean (hide / remove rows / delete files), what the next sync does in each case, and
the smallest correct option without a new setting. Files of the user are never deleted from the disk without an explicit choice. Result: ONE short
question in Hebrew for the maintainers with 2-3 options and a recommendation.

## copystyle8483: #8483 copy from a personal Word book loses the styles
Reproduce with a real DOCX fixture built in the test (bold, italic, underline, colour, highlight, size, heading): convert as the app does, open as
a personal TextBook, select (a) inside one line, (b) a whole line, (c) several lines, copy, and read what is written to the clipboard (HTML and plain).
Then the same for a library book: is it only personal books? Find where each style is lost (sliceHtmlBySelection returns null -> plain text? the span
colours? a setting "copy without formatting"? which default?). Fix at the root, one fix for all books. The plain-text copy does not change.

## selmark8484: #8484 selecting text that already has a highlight: the selection is invisible
The title says "from personal books": the triage looked at the personal NOTES, that is probably wrong. Main case: a DOCX with Word highlight (yellow
background) shown in the reader. #6756 / PR #6789 (c9b198ec3) fixed the selection over AppSurfaces.permanentMark only: check whether a background
that comes from the HTML of the book (docx_to_otzaria: which attribute?) is covered in dev, in the regular view, combined view, commentary pane, page shape.
Second case, only if proven: text with highlight in the note viewer / Quill editor = a separate problem, say so. Test first (fails on dev), real screenshots before/after.
Open PR #7669 (markers) touches the same drawing: check merge-tree.

## sticky8419x8156 (note for the coordinator, no work now)
With PR #8419 and PR #8156 merged together, side_panels_density_test "in compact mode more books fit" throws "LibraryStickyHeaders was used after being
disposed" (alone too): _RenderStickyLayout.headers is final, so a tree that moves to a new panel state keeps the headers of the old one. Debug only
(assert). Check again when the second of the two is merged. Also expectations: row 44 -> 38, touch 44 -> 48, 10 rail items -> 9 with PR #8436.

## notes8488: #8488 notes on commentaries ignore "show only notes of the visible text"
lib/personal_notes/widgets/commentary_notes_section.dart (374da65e, #1637, later #5989). Prove with a failing test: with the filter ON, notes on
commentary lines that are not linked to the visible text lines are still listed. Fix: the SAME existing filter applies to this section (use the
link data of the visible lines, as the commentary pane does; no second mapping). Filter OFF = as today. Check also the PDF notes sidebar.
The second wish (switch the section off completely) = a new setting: do NOT build it, write it under "for maintainers".

## ref8486: #8486 find-ref: "תשובות הרשבא תשובה קלג" does not offer part 1, whose units are called "סימן"
Real library data needed (TOC of all parts: how are the units called in each part?). Look for an existing alias mechanism in lib/find_ref
(alt_toc_flat_entry.dart, unit words) before adding one. Rule wanted: in responsa books the unit words סימן and תשובה (and their short forms that
already exist) are the same for matching; an exact word match ranks first. Prove no change for books that have BOTH levels (סימן and inside it תשובה)
and for non-responsa books: compare results before/after on a list of at least 200 queries. Do not slow down typing: branch perf29-find works on the
same code, read its NOTES first and check merge-tree.

## keys8487: #8487 (suggestion) collapse/expand an open commentator with the arrow keys
Scout first: what do the arrows do today in the commentary pane, the links pane and the PDF pane, and what does our open PR #8144 (arrows between
commentators + focus) add. If the arrows are free when a header has the focus: propose the smallest change ON TOP of #8144's approach.
Direction in RTL: left = expand, right = collapse (as the reporter says and as the tree widgets of the app do: check). Result = design + size, no code
unless it is under ~40 lines and touches no key that is in use.

## seg8493: #8493 page shape settings: the label "קטגוריה" breaks in the middle of the word
AppSegmentedControl, _labelFits: with maxLabelLines == 2 a single word that breaks inside itself is not counted as clipped (see notes/in/8493.md).
Prove with a test at the panel widths that exist (and text scale 1.0-1.3): the longest WORD of the label must fit in one line, otherwise go to the short
labels / two rows. #7664 is the history. Check all users of the control (grep) for layout changes; golden/baseline must not grow.

## report8494: #8494 no "report wrong link target" in the hover previews of the right-click menu
buildLinkContextMenuEntry and CommentatorLinksPreview._preview do not pass onReportTarget (#7631 has it elsewhere). Pass the same action built by
ContextMenuUtils.linkTargetReportAction; the SOURCE is the book and line of the menu, the target is the link. Personal books: null, stays null.
Test both sub-menus + that the report has the right source/target. No new UI kind.

## heads8496: #8496 spacing between the headings at the start of a book (שמות / פרשת שמות / ראשון / פרק א)
#8226 / PR #8245 fixed only parasha -> aliyah and is not in the reporter's build. Measure in dev the gaps between every pair of consecutive headings
(h1-h2-aliyah-h3-text) in the regular view, combined view and page shape, in px at the default font. If a gap in dev is still visibly out of line (say which),
propose ONE rule and show before/after screenshots. If dev is already even: say so with the numbers, no code.

## pad8413: #8413 PDF scrolling with two fingers on a touchpad: sometimes stuck, sometimes jumps
NEW information from the reporter (29.12): touchpad, two fingers; build of Friday 25.12; "the developer builds before were much better".
#8324 (merged 29.12) fixed scale jitter -> pinch, but that code is from 22.10, so it does not explain why it got worse lately. Find what changed in touchpad
PDF scrolling between ~10.12 and 25.12 (git log on lib/pdf_book, the pdfrx version in pubspec.lock, trackpad recognizer, axis lock, fling), replay the same
touchpad event streams (dense, sparse, jitter, slow start) on: the commit of ~10.12, of 25.12, dev. Result: table px moved per event stream. If dev = the good old
version: say "covered by #8324" with numbers. Otherwise test + fix.

## hang8498: #8498 [hang] 11 s in the accessibility bridge (UpdateComputedHypertext -> GetInnerText -> Utf8ToUtf16)
Same signature as #8100, closed by the engine otzaria-3.50.1-native.2. Question to answer from the ENGINE SOURCE of that build (public fork): does the fix
cover this path too? (a) yes: quote file/lines, result = "covered". (b) no: how many conversions per update, size of the change in the engine; no engine PR without
the coordinator. Also: does PR #8480 lower the size of the semantics update here (library update in the background while reading)? Say only what is measured.

## split29join: join of the split branches
Branches: refactor/split-a c9cb9daba, -b 14d1b4fe3, -c 2f4b3a4ab, -d 9c1813b56, -e 68be2b56f, -f ba0d7811e (all -2912). New branch refactor/split-join-2912 on the
newest upstream/dev: cherry-pick every commit, keep all of them, no squash, author dudua99, no attribution lines. Open PRs of others/ours that touch the same files:
list all with merge-tree; a file with a NEW conflict with an open PR (ours too: print8476 = fix/print-remember-choices-8476 touches printing_screen.dart,
#8481 touches fonts/search) -> say so in the VERDICT, the split goes AFTER it. One TABLE.tsv in Hebrew: file, lines before, lines after, new files, what moved, proof.
Then split_check over the whole range, full suite vs dev (parts), analyze, format, ui_lint. BODY.md in Hebrew. QA is a separate row.

## sug30: short check of issues that were never in the queue: 8430 8363 7880 7867 7851 7720 8006 8080
Read notes/in/<N>.md (8080: also notes/8080 if there). One table row for each: what is asked, is it already in dev (prove), bug or suggestion, is it possible
without a new setting, size, open/merged PR about it, decision needed from whom. A real BUG that can be reproduced: write it as "ROW: <key> bug ..." ready for the queue.
7851 and 7720 are library links (not the app): give the exact link data that is missing. No code.

## shots30: REAL app screenshots before/after for three READY branches (Linux build + Xvfb + library, like heads8496-shots did)
(a) seg8493 = fix/segmented-label-word-break-8493 @ 7e1782bed: page shape settings panel, narrow, text scale 1.0. (b) report8494 =
fix/report-target-in-menu-previews-8494 @ 033eae2f7: hover preview in both sub-menus of the right-click menu. (c) selmark8484 if its QA did not make them
(see prbody/selmark8484-qa). dev = bcaafd11b. One build of dev, one build with all branches merged locally. Push the PNG files to qa-shots/<K>-real and write the raw URLs
in prbody/shots30-fix. Never open the images; prove the state by widget text/geometry in the log.

## perf30 (three rows; round29.md perf29 rules hold: AOT/profile numbers, A/B in the same process or >= 5 repeats, identical results, >= 20% or it is not taken)
Before starting read btn-areas.md + perf-avoid-files.md + the VERDICTs of perf29-*: never repeat a measured/rejected candidate. Files with an open PR
of others: do not touch.
### perf30-weak: the ten everyday actions on a weak computer
Linux profile build, library, 2 cores, CPU limited to about a quarter (cgroup/taskset + cpulimit; write how). Actions, 7 repeats each, time from the input event to the
last changed frame + longest frame: open a book from the library panel, open from find-ref, switch between 10 tabs, open/close the search panel, the find-ref panel,
the commentary pane, settings, page shape, scroll 200 lines, close a tab. Sort by the longest frame. For the worst THREE: CPU profile, cause, fix (one commit each).
### perf30-first: the FIRST use after launch
First text search, first find-ref query, first open of a book, first commentary pane, first settings: first use vs second use (ms). Where the gap is > 300 ms: what is
built/loaded for the first time, is it needed, can it be smaller or lazy. AGENTS.md "Startup Path" is binding: nothing new may run before the first frame,
and no preloading that costs a user who never uses the feature.
### perf30-mem: memory with many tabs
15 text tabs + 2 PDF + page shape open: RSS and Dart heap after launch, after visiting every tab, after closing all but one, after 5 minutes. Which objects stay after
closing (heap snapshot by class, retaining path)? A real leak (grows with every open/close cycle, 20 cycles) = its own bug row with a failing test. Otherwise only
savings >= 20 MB per ten tabs.

## ref8486b: second round of ref8486 after the QA found wrong rows
Read prbody/ref8486-qa:VERDICT.md fully. Same branch fix/find-ref-responsa-siman-8486 (from e059f3583; no force push). Do (a): no reverse alternative in a book that has its
own תשובה/שאלה headings, and (b): only for a book whose name was read in full, with the unit word AFTER the phrase of the name. If (b) needs more than ~40 lines: find a
smaller correct rule or say so. Then chk.py on both query sets: bad = 0, and the wanted queries of #8486 still work. Put the doc comment of _TocBookCache back. Update BODY.md.

## pdfext8505: #8505 (suggestion) open the PDF file in the default reader of the computer, from the right-click menu
Scout first: existing menu entries of a PDF book (library panel, open PDF book, tab), launchLocalFile, "open location". Rules: only a book that is a real file on the disk
(personal / library PDF folder), never a protected or encrypted book and never in the state where external opening is blocked (cipher mode: external_link_launcher);
desktop only. No new setting. If it is <= ~60 lines: build it with tests, BODY.md with "for maintainers: wording and place". Otherwise only the design.

## pdfmem30: memory that stays after a PDF is closed (found by perf30-mem)
Read prbody/perf30-mem-fix:BODY.md fully; harness on wip/fix-perf30-mem @ 1447113c7. Measured: first PDF +237 MB native that never comes back, +15.6 MB per open/close
cycle of 2 files. Attribute it: heaptrack (or jemalloc/LD_PRELOAD profile) on the Linux profile build, 10 cycles of open + read 5 pages + close. Who holds: pdfium document,
page/font caches, bitmaps (ui.Image not disposed), raster cache, the pdfrx worker isolate, the text extraction of the search? Then decide:
(a) a missing dispose/close in OUR code -> failing test + fix, one commit; (b) in pdfrx -> minimal repro + exact place, no upstream PR without the coordinator;
(c) allocator fragmentation / a bounded cache -> numbers, no code. Our open PRs #8457 and #8439 touch the PDF code: check that you do not repeat them.

## perf30-shape: page shape on the weak computer (the one action perf30-weak could not measure)
Continue from wip/fix-perf30-weak @ f4d23b049 (its "next:"): fix the finder, measure open page shape / switch page / scroll columns, 6 samples each. Longest frame > 150 ms
of UI thread work that is not text layout: profile, fix >= 20%. page_shape_screen.dart and simple_text_viewer.dart have open PRs of others: only new hunks.

## ref8486c: third round of ref8486 (one lost correct row)
Read prbody/ref8486b-qa:VERDICT.md + BODY.md fully. Branch fix/find-ref-responsa-siman-8486 from 6050520a9, fast-forward only. Query "רשב תשובה יב": dev returns
"שו״ת רשב״ן אורח חיים תשובה י"ב", the branch loses it. Find the MECHANISM first (same book requested twice with a different responsaUnitAlias? dedup key of TocBatchRequest?
a per-book / per-query limit?), write a failing test, then the smallest fix. Rule to reach: every correct row of dev stays; only rows of the "סימן" form are added.
Run cmpstrict on both sets (author 19,764 + QA 680): bad=0 and every dev row that disappears is listed and explained. If there is no small fix, say so: then we ship nothing
rather than a partial change. Update BODY.md.

## dl8508: #8508 Android: the first library download stops at ~70%, only the remaining-time estimate keeps changing
Version of the report 0.9.98+99802, no errors.txt, 24 GB free. Do not guess that it is the network. Read the download path of the library on Android (split parts, resume,
extraction, progress), and its history up to upstream/dev: #8293, 2915b685, 5be92a00, #8350, our #8485 is not related. Reproduce with a local HTTP server:
(1) the server stops sending in the middle of a part without closing the connection: is there an idle timeout, a retry, a message? (2) connection reset; (3) the app goes to
the background / screen off for a few minutes (Android: only read the code, note ANDROID-LOCAL-CHECK); (4) a server that ignores Range. Already fixed on dev after 99802? Then
say by which commit and stop. A case where the screen stays with a counting clock and nothing happens = bug: failing test + smallest fix. Open PRs on the same files: check first.

## ref8486c-qa (coordinator)
The fix changed the ranking cut (_rankResults), so the QA must be on ORDER too: dev vs branch, all rows, own new query set (>= 400, incl. books that are not שו"ת and
queries with exactly 19-21 and 99-101 dev rows). Every dev row that disappears = listed. Also cap: can the list grow without limit when all rows are unitAlias? Merge with
refactor/split-join-2912 @ 18507b5e1 conflicts in find_ref_db_isolate.dart: expected, only report which hunk.

## perf30-join: one PR of all speed work of 29-30.12
Base: perf/new-2912c @ ac06b6068 (READY+QA). Add what perf30-first / perf30-shape / earlier READY perf branches of notes/new29*.md marked "held for the joined PR" bring
(only with a measured gain; perf/new-2912-after8419 stays out until PR 8419 is merged). Rebase on upstream/dev, commits kept (no squash), merge-tree vs all open PRs and vs
refactor/split-join-2912. BODY.md: one table row per commit: what was unnecessary, before, after, how measured. Take this only after perf30-first2 AND perf30-shape are done.

## topbar30: the top bar is laid out again on every scroll frame
Found by perf30-shape (wip/fix-perf30-shape @ 06d457885, 3.5% of the scroll profile): _AdaptiveTopBarLayout is laid out on every frame while the text scrolls. Find who marks
it dirty (which listener / setState / position notifier), in the regular text view, page shape and PDF. If a value that did not change causes it: compare before notifying, or
move the listener down to the one widget that shows the position. Test: a scroll that does not change the shown title/position = 0 layouts of the bar. Measure before/after.
Branch perf/topbar-3012, base upstream/dev, no conflict with perf/new-2912c. Below 1% gain or > ~30 lines: only report.

## dlverify30: the first download stands still at 73% while the file is verified (measured by dl8508)
Read prbody/dl8508-fix fully. After part-000 (1.99 GB) the ranges are joined and sha256 runs with no report to the screen: the bar stands and "נותרו כ-20 שניות" is frozen
(24-25 s on a fast cloud machine, longer on a phone). The updater already offers onVerifyProgress/onAssembleProgress; _downloadAsset does not pass them. Check git log: was it
passed before? Then the smallest change: pass them on, show the existing wording of a verification step if there is one (new text only if there is none, through the catalog),
clear the frozen time estimate. Same place for the update path if it has the same gap. Failing test first (events emitted during verification). Files changed by our open PRs
#8485 / #8510 (empty_library_assets.dart is a new part file there): base = upstream/dev, report the conflict with 8510. Body line: "Refs #8508" (not proven to be the report).

## text8422: #8422, the reporter answered (30.12 05:03Z): "it was mine, and it was the TEXT DISPLAY button" (תצוגת הטקסט), not continuous reading
Books: Ritva, Shaf, Meiri, Beit Meir, Kovetz Shitot Kamai; Windows, 0.9.98+99803, library 44, build of the reader toolbar. Read notes/in/8422.md and what scout29 found.
When is the "תצוגת הטקסט" button of the reader toolbar not shown: per book type, per width (goes to the overflow menu?), per toolbar settings, after a side panel is open, after
a restored tab? Reproduce with the real toolbar at normal widths and with these books. Changed in git log lately (toolbar actions, ToolbarActionId)? Regression -> failing test +
smallest fix. If it is hidden on purpose or moved to the menu: say where it is now and stop. No comment on the issue.

## readerlinks30: the whole reader is rebuilt twice for every window of links while scrolling
Found by topbar30 (read prbody/topbar30-fix:VERDICT.md, option א). shouldRebuildReader (text_book_screen.dart:987) lets linksLoading / links / awaitingInitialLinks / contentVersion
through. Who below really needs each field (simple_text_viewer.dart:2904 reads state.linksLoading; files with open PRs of others: only new hunks)? Give that widget its own narrow
BlocSelector and filter the field out of shouldRebuildReader. Nothing visible may change: link underlines, commentary panel, loading marks, page shape, PDF. Measure in the app
(profile build, weak cgroup): rebuild count of the reader per 40 wheel steps and longest frame, before/after, 6 samples. Gain < 10% of UI time of the scroll: report only.
Branch perf/reader-links-3012, base upstream/dev, failing count test first.

## dlverify30shots: real shots for dlverify30
Branch fix/download-verify-progress-3012 @ be97821a7 vs upstream/dev bcaafd11b, real app on Xvfb, Hebrew, empty library, local HTTP server like in prbody/dl8508-fix (first part
> 64 MB; make the verification long enough to shoot, e.g. a big part + a weak cgroup). Before: bar stands, frozen time. After: "מאמת את הקובץ…" with a time that goes down.
Push to qa-shots/dlverify30-real, prove the texts from the widget log, never open an image. Result prbody/dlverify30shots-fix.

## hoshen8512: #8512 find-ref: "חו"מ" gives חומת אנך and not Choshen Mishpat of the Tur / Shulchan Aruch
Library v44, real worker. (1) What do "חומ", "חו"מ", "חו״מ" and the same for "או"ח", "יו"ד", "אבה"ע" return today (all rows, dev)? (2) Is the short form in the acronym table of
the library for these books (data) and what rank does it get (exact alias = 4?) against a title PREFIX match "חומת"? (3) git log -S: did it work before (regression)?
Palmoni5 on #8078: aliases are added in the site and come with the next library: so if the alias is missing in the data -> LIBRARY, no code. If the alias IS there and an exact
short form with a gershayim typed by the user loses to a prefix of a longer word -> ranking bug: failing test + smallest fix, with cmpstrict on the big query sets
(wip/fix-ref8486c-data, wip/qa-ref8486c-data): list every query whose first 5 rows change. Open PRs on the same file: 8511 8459 8437 8432 8431.

## hang8514: #8514 hang of 33 s, version 0.9.99+99900, plugin tab open, semantics on, library update running (allowed until 31.12)
Read notes/hang29.md rules and notes/in/8514.md. Dart build-id f436e35de38069fdc956b7648b907371, commit 4c3b02908cee: find the CI run and its symbols; decode app.so offsets.
Not found: rebuild that commit with the same Flutter for Windows only if a CI symbols artifact exists; do not guess names. Then: what runs on the UI isolate while a library
update is running and a plugin tab is open (63 ms CPU of 250 = mostly waiting, 21,121 page faults)? One sample only: a fix needs a reproduction. Otherwise say what is missing.
Added by the coordinator from the full report (build ci-52081562296; engine PDB 566DEC81E1AB4280938FA1AD25DEF69E1 = the patched engine of that build, native.1 or native.2? say which):
process up for 13.7 hours; 30 s before the hang two update downloads had timed out; 41 threads; other threads idle. NOT proven to be accessibility: symbolize flutter_windows first.
UI stack: +0x902d87 +0x9025bc +0x9048e7 +0x916634 +0x7f6844 +0x7f4e22 +0x841eb5 | app.so 2d0bc4f 13fc0fb 2cf9335 15077c1 15076b5 1fb7b3c 1fb77d6 2cfb9ac 13d5dc6 13e57d0 13e56a0 13c3b19 13c380c 13c3783 13bff4b 13bfe05 13bfdcb 2d0b99f |
+0x81f3ad +0x81faff +0x81ff9f +0xde5430 +0x74f6ba +0x72b313 +0xe1ee8 +0xd7307 +0x1b937 +0x33e36 +0x35e05 +0x35f1b | user32 | otzaria.exe+0x22ff0 +0x3c709
21,121 page faults in 33 s with 63 of 250 ms CPU: memory brought back from disk after the app was idle for hours is a serious candidate; check whether the top frames are a GC (old space sweep / mark on the UI isolate).
