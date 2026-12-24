# btn-toc QA (coordinator, 24.12)
Branch perf/toc-from-reader-btn-toc @ d02e9fe2b6, text prbody/btn-toc-fix. I read the diff: right idea, small. Look for ONE case in which the
copied header becomes worse: a reader whose `state.book` is identical but whose `state.tableOfContents` is of other lines (corrected text,
Markdown, an empty tree after a failed load, a book reloaded by a library update while the reader still shows the old lines);
continuous reading mode (joined paragraphs); tzurat hadaf of a masechet; page shape column with `reportBook`; a second window.
Repeat the equality run with another seed (≥300 places) and with BOOKS THAT HAVE NO level-2 heading. Clipboard: plain and HTML both.
After QA the commits go into PR #8160 (same root cause: bookmarks) as extra commits: check `git merge-tree` with
fix/bookmark-address-memory-r24-dup and give one joint BODY.md (keep the style of PR #8160's text; its numbers table + the copy table).
