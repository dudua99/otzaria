# btn-nav qa — in-book search uses the lines the reader holds (24.12, coordinator)

Independent QA of `perf/in-book-search-reader-lines-btn-nav` @ 3256d0e8e (read prbody/btn-nav-fix, notes/btn.md section 0, QA.md). NOT by the session that
wrote it. Result prbody/btn-nav-qa (VERDICT, BODY with the final Hebrew text, before/after table kept). Work on the same branch, new commits on top.

## Required correction (found in my review; a real loss of results as it is now)
`_wholeLoadedContent` trusts "no false flag". That is not "the whole book". When getBookContentRange returns null, `_onLoadContent` opens with
`_quickPreviewLoader`: about 20 lines, and `_buildPreviewLoadedLineFlags` marks all of them loaded. When the book opens at line 0-10, previewStartLine = 0:
content = the first ~20 lines, every flag true, `_loadFullBookInBackground` still running (or failed). A search at that moment scans 20 lines, reports few or
no results, and TextBookSearchView keeps this list (`_contentFuture`) for every later search until the tab goes to the background. Opening a library
search result with the query filled runs the search exactly in this window. dev reads the whole book there.
 1. First a failing test on the branch: the bloc opened through quickPreviewLoader (constructor argument) with a range loader that returns null, whole-book
    read delayed; search before it finishes → must read the book (contentReads 1 more) and find a word of the LAST line.
 2. Fix at the source, in TextBookBloc, which knows it: the held lines are the whole book only when `_loadedContentBookTitle` is this book,
    `_loadedContentTotalLines != null && == content.length`, flags.length >= content.length and no false flag. The preview path passes no totalLines, so it stays
    null there. One small getter on the bloc, used by contentLoader; no logic on flags in the view. Check that a book switch, a reload with preserveState and
    `_releaseContentOutsideWindow` cannot leave a stale total.
 3. The same question for a range answer whose totalLines is smaller than the book: v44 is exact for all 8,372 books (I counted line rows against
    book.totalLines, and lineIndex 0..n-1), but check user_books.db and attached databases: import, re-import, edit of a personal book.

## Prove equality (the author left this open)
- ALL official books, not 257: `content held by the reader` == `splitContentLines(getBookContent(book))` (the bench in prbody/btn-nav-fix; skip timing).
- personal books: txt, docx, md, a DB-backed one, a file changed after import; an attached database; a split tab; a book with a versionTitle.
  For a file changed after the import: what does dev show in results, what does the branch show? The line numbers must fit the lines on the screen.
- ≥200 (book, query) pairs through the real search: same results, order, snippets, highlighted words, truncation: old against new.
- a search started while the warm-up is running, and one during a tab switch (content released): complete results both times.
- lists are never changed in place after they were emitted (I checked `_applyContentRanges`, `_releaseContentOutsideWindow`: they copy). Verify the rest.
## Numbers
Repeat before/after once more on the final head: big book cold/warm normal + weak, small book. The author saw one weak launch end after 2 s with exit 0 before any
action: run ≥10 weak launches; if it happens again on dev as well, write it to notes; if only on the branch, stop.
Merge check (git merge-tree) against the live PRs #8160 #8163 #8046 #8072 #8120 #7528 #7939 and against perf/reader-late-passes-btn-reader2.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.

## HANDOVER 24.12 14:45 (the run was stopped by the 5-hour usage limit; its container is gone, only what is pushed exists)
Nothing was done yet beyond reading. The correction already exists: wip/fix-btn-search2 @ 7c1cb5b6b has `TextBookBloc.loadSearchContent` with exactly the required
check (`_loadedContentTotalLines == content.length`, flags length, book identity) and a bloc test. Take that lib version over (replace `_wholeLoadedContent` in
the view), keep both test files, add the quick-preview test and the rest of this note. btn-search2 does not touch this any more.
