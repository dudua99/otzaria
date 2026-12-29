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
