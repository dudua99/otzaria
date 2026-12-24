# btn-links2 step FIRST — is the "קישורים" panel always at its maximum width above a threshold?

Real app (Linux profile build, library v44), scenario links_width_test.dart (this branch). Sample: links-sample.tsv = 322 lines with > 60 rows in the
`link` table, one random line per book (304 books) + the largest line of each book with > 300; menu rows = getBookLinksInRange(line) minus
dependent-text links, through paragraphLinksMenuVisibleLinks (as CommentatorsContextMenuCache.prefetch + buildParagraphLinksMenuChildren).
Label space: calculateAppMenuLabelMaxWidth(maxWidth: 320 - itemPadding) = 272 px (menu max 320, itemPadding 24+24, font 14).
Window width 1280 and 800 give the same cap (320 is reached from a 336 px wide window); only text scale changes the result.
Fonts here: Typography(linux) = Roboto + system fallback for Hebrew; Windows (Segoe UI) will differ, so a thin margin proves nothing.

| menu rows > T | lines | books | narrower than max, fallback labels @1.0 | resolved @1.0 | fallback @1.5 | resolved @1.5 | min widest/limit, resolved @1.0 |
|---|---|---|---|---|---|---|---|
| 60 | 144 | 140 | 39 | 37 | 17 | 16 | 0.33 |
| 80 | 80 | 76 | 21 | 20 | 8 | 8 | 0.33 |
| 100 | 59 | 55 | 14 | 13 | 4 | 4 | 0.33 |
| 120 | 43 | 39 | 9 | 8 | 2 | 2 | 0.33 |
| 150 | 27 | 24 | 4 | 3 | 0 | 0 | 0.87 |
| 200 | 15 | 13 | 1 | 1 | 0 | 0 | 0.87 |
| 300 | 11 | 11 | 0 | 0 | 0 | 0 | 1.08 |
| 500 | 6 | 6 | 0 | 0 | 0 | 0 | 1.40 |
Narrowest examples (> 60 rows): מדרש אגדה 5179 (131 rows, widest label 88 px), בראשית רבתי 387 (68, 95 px), נחלת אבות על אבות 5 (86, 104 px),
שני לוחות הברית 3625 (141, 105 px).
Resolved label wider than the fallback in 62 of 144 lines; in 2 lines the panel width crosses the maximum only when the labels arrive.

=> There is NO threshold <= 150 for which the panel is always at its maximum. The spacer width must come from the package's batched measurement,
plus the one optional label-future field on AppContextMenuEntry (notes/btn-links2.md, "Width"). A threshold > 500 would hold here (6 lines,
margin 1.40) but leaves the 165-374-row menus slow, so it is not the answer.

## Leads found on the way
Real right-click path checked with links_overflow_test.dart (בראשית line 2, 1,039 menu rows, one launch each, normal):
- plain right click -> open "קישורים" -> after 20 s and 40 s: 533 label Texts equal to a fallback label; 0 "worker queue capacity" lines in the log.
- same, labels first resolved 4 at a time (LINKS_PREWARM=1): 512.
So ~21 of 1,039 labels stay at the short fallback in the real path but resolve when asked 4 at a time; not yet repeated (1 launch a side), cause not
found (no queue overflow logged in this path; the error is swallowed in Link._computeDisplayReference and the fallback is cached).
Earlier, from the width harness (all labels of a line at once):
1. Resolving ALL labels of a big line at once (what happens today when the MAIN context menu opens: the "קישורים" children are built in
   _LazyAppSubmenuButtonState.initState and every row's FutureBuilder starts link.displayReference) overflowed the DB read worker in run 1:
   29 x "DbReadWorkerBusy: worker queue capacity" (db_read_worker.dart:546) for getBookTocFromDb of OTHER books. Link._computeDisplayReference
   (links.dart:396) catches the error and the fallback string stays in _displayReferenceCache, so such labels can stay short for the session.
2. 36 lookups did not finish within 3 s even 4 at a time (label-timeouts.txt; e.g. משנה פאה 2 -> ספר היראה, המאור הקטן על חגיגה). The first run
   without a timeout hung on one of them. בראשית line 2 has 1,039 menu rows here; resolving them 4 at a time took 15.6 s (incl. timeouts).
