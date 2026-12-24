# btn-readerB qa — the report dialog uses the heading tree the reader already holds (24.12 21:36, coordinator)

NOT by the session that wrote it (99-U7/U9 run of 24.12). SHORT: about one hour. Branch perf/report-dialog-toc-btn-readerB @ c57366b1d (one lib file, +15). Read prbody/btn-readerB-fix.
I read the diff: correct; both trees come from the same getBookToc, no display filter on the reader's list.
1. The open question of the author: weak, cold sample, 3 of 5 launches show more frames/CPU in the 15 s after the dialog (36/47/74 against 18-23). Interleave dev/branch in one container, 6+6 launches,
   cold sample only, and measure from the click on the row to the end of all work (idle), not a fixed window. Total work of the branch must not be higher. If it is → NOT READY, find why.
2. One small book (בראשית) and one medium (ברכות), weak 3+3: not worse.
3. Equality of the whole frozen target map (currentRef and every other field), dev against branch, on 5 books: normal line, heading line, first/last line, a line inside a long section; with a commentary open
   (report on the commentary book = its own tree), split view, page shape, an alternative edition, a personal book, from a PDF side text; reader open while a library update replaces the DB (by code is enough).
   Also a book for which _requiresWholeBookContent is true (text_book_bloc.dart, the tree is then built from the rendered text, not read from the DB): is a report possible there at all, and is the address the same?
4. The report opened immediately after the book opened (before the tree is in the state): must read as before, no exception.
5. analyze, format, ui_lint, the 19 test files, merge-tree with #8079 and dev.
BODY: shorten prbody/btn-readerB-fix:BODY.md (Hebrew, no "לבדיקת QA" line). Title: "דיווח על טעות בספר: הטופס נפתח בלי לקרוא שוב את כל כותרות הספר". `Refs #1692`. Result prbody/btn-readerB-qa.
