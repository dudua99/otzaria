# 29.12 (dev = 2f553ff46). Public file: no private report data here.
In the night 18 of our PRs were merged. #8307 #8325 #7669 were closed by Y-PLONI, each with a regression that he reproduced. Before you touch an
issue, read it itself (gh or web, the triage block has file names) and look for a newer PR or comment. Milestone not required for these rows.
Rebased work goes to wip/re-<PR>; new work to a fix/ branch. No PR, no comments. Result prbody/<K>-fix with VERDICT.md + complete BODY.md.

## 8305b (Y-PLONI, #8305 is MERGED: "handle quickly and thoroughly")
His words: the database does not tell the built-in structure name (UserImportParser.defaultHeadingStructure) from the same name that the user
typed explicitly in the structure column, so when it is the only structure both are hidden. Failing test first (import file with an explicit
structure of that name, one structure only: its node must be shown; without the column: hidden). Root fix: record at import time that the name
is a default (what does the user db schema offer? existing databases must keep working, no migration that breaks an older app; if a marker is
impossible without a schema change say so and give the smallest option). Re-import, merge/attach, several structures, export/backup paths.
PR title: תיקון המשך ל-#8305 ... , Refs #8278.

## re8027n (notes screen: the OLD design of PR #8027 was merged by mistake)
#8027 (cards, head 5e0703d6b) was merged; Y-PLONI wrote that it was by mistake and asks Nathaniel about a revert. The version for the new
design is ready: wip/re-8027 @ b8dbcc251, QA READY (prbody/re8027-qa). Rebase it on the current dev as a follow-up that replaces the cards by
the CompactListRow rows (conflicts in personal_notes_screen.dart and its test). Final screen = exactly the screen of wip/re-8027. Branch
feat/notes-screen-compact-rows-7982. Fresh REAL SHOTS before (dev) / after. Watch open PR #8419 (Nathaniel, side panels): merge-tree.

## 8385q (PR #8385, Y-PLONI: "did you check deeply for false matches??")
Branch fix head 796630d78 (daf that is not found no longer removes the identified book). Measure on the real v44 with the real code, dev against
branch: at least 5,000 queries in several families (book + daf that exists / does not exist, nickname + daf, book + siman, two-word books,
abbreviations, daf-like words such as "דף", "כה", names that are also numbers, commentator + tractate + daf). For every query whose results
changed: count, classify right / wrong, list all wrong ones with the reason. Fix what is wrong with the smallest rule, test per class. VERDICT:
a short hebrew answer for the PR with the numbers, honest about what stays.

## 8114c (PR #8114 went to draft: CI failed after merging with dev)
analyze error: test/book_common/view/commentator_links_preview_test.dart:373 "void Function()" given to ValueChanged<Link>? (a merged PR
changed a callback type). Rebase on dev, fix the test and look whether other callers changed as well; run the tests of the touched widgets.
Push to wip/re-8114.

## re8307 (#8307 closed: list of previous places in the back button of the PDF, #8234)
Y-PLONI measured with hit-test, Android profile, RTL: the button of dev takes taps in 48x48, the two parts of the new button were 38x40 and
24x40 (compact density 34x36 and 22x36); taps at the edges were lost. Read his whole comments on the PR. New branch on dev (toolbar was changed
by #8306/#8309): keep the refactor to one widget for all readers, but every part must keep a touch target of 48x48 (or not less than dev) on
touch platforms in every density, without moving the other buttons. A hit-test test per platform profile + density + direction. Include the
follow-up of #8331 (branch fix/back-history-duplicates-8331 @ 784899f1b) only if it is needed for the same code; else say how it applies.

## re7669 (#7669 closed: #4394 marker closer to the word after it, square script in parallel pairs)
Two regressions he reproduced against dev: (1) an active selection in a paragraph moves to other words after a width change, because the PR
changes RenderParagraph.text during layout and Flutter rebuilds the selection fragments; (2) copying plain text without a marker source also
turns an original hard space after "סעיף" into a normal one. Read his closing comment fully. Reproduce both on the old head d457e8b6a with
failing tests first. He says: the selection ends must be kept by offsets across the relayout, and the spaces that were made for a marker must
be known by their origin, not by the shown text. Look first for a design that never changes the text in layout (spacing by a zero-text
placeholder, letterSpacing on the marker span only, or a painter offset). If no such design keeps the look the maintainers approved, stop with
a clear comparison. Base = current dev, 5 commits or fewer, branch feat/marker-spacing-4394-v2. Big unit.

## 8424 find-ref: a "על" in the query ("חידושי הר"ן על פסחים") gives nothing, without it the book is found
Related: #8301, #5599, #8379. No open PR check first. General rule, not one book; false matches measured like 8385q (2,000+ queries).
## 8423 find-ref: the book name twice in the result (Beit Meir)
qualifyAltTocReference in lib/find_ref/repository/alt_toc_flat_entry.dart adds the book name when the root of the TOC is a shorter form of it.
Count all books of v44 with the same double name, fix by rule, no loss of a level that carries information.
## 8411 find-ref: a word that decides between mishna and gemara (issue by Bshlomecha, a full spec)
Read it fully; "משנה ברורה" / "משנה תורה" are names. Check that nobody took it. Dev against branch on 3,000+ queries: only queries with a
deciding word may change.
## 8421 the count of reports on the settings screen does not update after a report from a book
ReportsCard loads only in initState. Smallest fix: listen to the existing change signal of the queue / sent history, no polling, no new setting.
## 8401 down arrow starts an endless scroll that only a restart stops (0.9.98+99803)
ProgressiveScroll (lib/widgets/misc/progressive_scrolling.dart): Ticker runs while _scrollDirection != 0. Find every way in which the KeyUp is
lost (focus moves to a dialog / PDF webview / another window while the key is held, hebrew layout change, IME, tab switch, widget disposed and
rebuilt, isolated key events). The book may also grow at the end (lazy ranges) so that the end is never reached. Compare the reporter's version
with dev by git log; a real reproduction before a fix. A pure guard is not a root fix.
## 8412 a segment opened from the commentators pane / page layout is not selected as it is from find-ref
Triage: linkSelectedLine / openBook(selectLine: true). It is a suggestion, but the same behaviour already exists for find-ref and personal
notes. List every opening path with its current behaviour (table), and prepare the change only for the double click in the commentators pane and
page layout. Say what the maintainers should decide for external links and history.
## 8399 OC of the Shulchan Aruch: no commentator marks in the text, in YD/EH/CM there are
Check v44 (line_marker / anchors per book) and the per-book display setting; #8176 is another symptom. App bug: fix. Data: exact rows + repo.
## 8420 + 8415 (library data, one unit "libdata29")
(a) OC 447:8 has only Magen Avraham s"k 16, which belongs to 447:5; s"k that belong to seif 8 are missing there. See whether SeforimLibrary#310
already fixes it; count how many simanim have the same shift. (b) Rashi Genesis 33:18 "ויחן את פני העיר" ("ערב שבת") is missing: is it missing in
the text, or not linked? Fix in the right repo as a patch in wip/fix-libdata29, no push to that repo. Do not touch the linker.
## 8425 + 8426 (biographies sources, one unit "bio29")
Card shows source.title ?? source.url: sometimes the bare name of the person, sometimes a long URL. Wanted: the name of the source site (Wikipedia,
Wikitext ...) as the link text. App: biography_card.dart + BiographySource.credit; count the values in the data (repo toldot-gedolei-yisrael).
One rule in the app, no change of the data unless needed.
