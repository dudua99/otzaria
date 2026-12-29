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
