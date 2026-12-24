# btn-nav4 — on a weak computer "next segment" / "next chapter" builds the whole reader list 5 times (24.12 22:20, coordinator)

Continues prbody/btn-nav3-fix (VERDICT "LEAD", BUILT-TYPES.log, nav_test.dart with the actions). Numbers there: weak 15,150 widgets, 195 lines, the list + viewport 5 times; normal 3,269 / 39 / once.
And a UI block of 210-290 ms, 2-3 seconds after the click.
1. Base your work on upstream/dev MERGED with perf/reader-rebuilds-btn-reader3-qa (PR #8205: the reader keeps lines when only currentTitle / late states change) — first measure whether #8205 alone already removes the
   extra builds. If yes: write it down, no more code for this part.
2. Otherwise find the cause: weak, --count-builds, one local debugPrintStack in buildOuterList (never committed). Suspects: UpdateVisibleIndices during the 250 ms animation of scrollToSourceLine, the settle jump after
   long lines are built, the content range / links window of the new region, CombinedView.build() (`_readerItems.clear()`) on widget.data changes.
3. What runs 2-3 s after a jump (UI block 210-290 ms, lag_wait 170-235)? Name it. If it is ours and can wait for idle or be split — fix; never drop work that the user needs.
4. Win rule: >=20% AND >=20 ms on weak, or a very small change removing a proven needless rebuild; nothing gets worse; the text after the jump equal to a fresh reader at the same place (use the equality harness of
   wip/qa-btn-reader3 qa-local/qa_equal_test.dart).
Not touched: hunks of #8046, #7939, #8203 and perf/side-pane-reader-rebuild-btn-nav2. One change = one commit with its test first.
Rules notes/round24.md + notes/btn.md section 0. Result prbody/btn-nav4-fix. No PR, no comments.
