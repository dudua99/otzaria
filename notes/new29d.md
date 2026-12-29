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
