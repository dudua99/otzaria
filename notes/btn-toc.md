# btn-toc - actions that read the whole heading tree again from the DB (24.12, owner task; does not need btn-harness)

Read notes/btn.md first (section 0 QUALITY FIRST, and "Known pattern 1" at its end: the list of places and the numbers).
PR #8160 did it for bookmarks: branch fix/bookmark-address-memory-r24-dup is the example (small diff, equality proof on the real library).

For EVERY place in the list (and any other you find with `git grep -n "\.tableOfContents" lib`, also `loadBookToc`, `refFromIndex(`):
1. What does the user press, and is the book open in a reader at that moment, so that its `TextBookLoaded.tableOfContents` is at hand?
2. Measure the present cost of the action on v44: small book, 700 headings, 9,000, 33,000 headings; normal and `taskset` one core.
3. If the list is at hand: pass it as a parameter down to the function. No cache, no global, no new state. If the book is not open: is one
   line enough (`refFromDbLine`, one SQL row) instead of the whole tree? Only if the result is proven equal; otherwise leave it.
4. Equality: ≥200 real places per function, old result = new result. Any difference → explain; if the new one is not clearly right → keep the old.
   Pay attention to: Markdown/HTML books (tree of displayed lines), books with a corrected/overridden text, commentary column (another book than
   the reader's), "currentIndex" of a segment inside a joined paragraph.
Most important: copy with header (`CopyUtils.extractCurrentPath`: three callers) - the user presses Ctrl+C and must get the text at once.
Check there also what else is awaited between the key press and the clipboard, and time every part of it.
One branch, one commit per area, tests that fail on dev (DB closed → the action still works from memory). `Refs #1692`.
Result prbody/btn-toc-fix with a table: action | before ms | after ms | places compared | differences.
