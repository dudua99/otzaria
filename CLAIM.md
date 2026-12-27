claim: fix-8296r
time: 2026-12-27T01:54:39Z
worker: 00-W6
plan: refactor the book-title toolbar widget into one shared widget used by text reader and PDF reader (notes/re8296.md), title not selectable in both. Result prbody/8296r-fix.
instructions: FIX.md + notes/re8296.md
wip: wip/fix-8296r (not yet)

2026-12-27T02:02:32Z progress
wip: wip/fix-8296r 015ec1015
done so far:
- commit 1 5772ef775: test/pdf_book/pdf_toolbar_book_title_test.dart from fix/pdf-title-not-selectable-8235 (0da0c6c83)
- commit 2 015ec1015: shared lib/book_common/view/reader_book_title.dart (ReaderBookTitle + startTruncatedTitle), used by text_book_screen _buildTitle and pdf_book_screen _buildPdfCenter; analyze clean
next: build native assets (pdfium), run test/pdf_book + test/text_book title tests on branch and base, ui_lint, merge-tree vs open PRs, write prbody/8296r-fix

2026-12-27T02:12:02Z progress
wip: wip/fix-8296r; final branch fix/shared-book-title-8296r @ b2bb2b6b9 pushed
done so far:
- test fails 5/5 on dev (Expected <0>), passes 5/5 on branch
- needs libgtk-3-dev for native assets (apt)
next: running related suites (/tmp/tests.txt = files importing text_book_screen/pdf_book_screen + test/pdf_book) on branch and base worktree /home/user/base: flutter test -j 1 $(cat /tmp/tests.txt)
heartbeat: 2026-12-27T02:27:12Z (loop, suites running)
heartbeat: 2026-12-27T02:42:14Z (loop, suites running)

2026-12-27T02:53:26Z progress
branch fix/shared-book-title-8296r @ 925b9b906 (3 commits) pushed
done so far:
- branch suite: 1899 pass, 2 fail = pdf_page_keys (fixed in 925b9b906, 35/35 now) + support file wrongly listed (load error, not a test)
- ui_lint no new, format/analyze clean, merge-tree: only #8296 itself conflicts
next: base suite running in /home/user/base (log /tmp/suite-base.log), then prbody/8296r-fix (draft BODY in scratchpad)
heartbeat: 2026-12-27T02:57:16Z (loop, suites running)
heartbeat: 2026-12-27T03:12:18Z (loop, suites running)
heartbeat: 2026-12-27T03:27:21Z (loop, suites running)

2026-12-27T03:33:57Z done: prbody/8296r-fix e9286b6 (branch fix/shared-book-title-8296r @ 925b9b906)
