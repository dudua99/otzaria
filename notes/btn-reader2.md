# btn-reader2 — after a book is already on the screen, its lines are built again 3-6 times (24.12, coordinator)

Rules: notes/round24.md, notes/btn.md (section 0 QUALITY FIRST), notes/btn-reader.md results: `git show origin/prbody/btn-reader-fix:VERDICT.md`
(candidate 2), the scenario and the instrumentation are in that prbody. Tool: `perf/action-probe-btn` @ 9e9398c50 (the stamp bug found there is fixed).

## What was measured
Opening a book emits `TextBookLoaded` 11 more times after the text is shown: divineNames, contentVersion x3, shownCommentators x2, heCategories,
links+linksLoading, commentators loaded (groups/available/loaded/succeeded/rare), activeCommentators, linksLoading.
All pass `shouldRebuildReader`. 179 line builds for 38 lines. After the first content frame: 35-86 ms UI work (normal), 33-206 ms (weak), in
frames of 70-103 ms on weak → over the 50 ms block budget. It is what the user feels as "the book opened but the wheel does not answer yet".

## The place to change (read by the coordinator on dev b872addec)
`lib/text_book/view/combined_view/combined_book_screen.dart:2972-3165` already has an item cache (`_readerItems`, our commit 9c2f6c43b6, for the
selection only). `buildOuterList` CLEARS the whole cache on every change that is not a selection (3027-3042). So a late state that no visible line
shows still rebuilds every line. The fix is there and NOT in `text_book_bloc.dart` (5 open PRs) and not a new cache:
1. For each of the 11 passes write down which fields changed and which code INSIDE an item (from `buildExpansiomTile` down: reader_line_item,
   reader_line_spec, reader_line_render, expansion card, context menu builder) reads them. Table in the VERDICT, file:line for each read.
2. A field that is read only when a menu is OPENED or a key is pressed (`linksLoading`, `commentatorGroups`, `availableCommentators` in
   `buildCommentatorChildren` 1676-1720 and 1922) → that code reads the LIVE state (`_textBookBloc.state`) at that moment instead of the captured
   one. Then the field leaves the invalidation condition. This is also more right than today: an open menu sees the fresh list.
   ‼ `commentatorsEnabled` and `hasParagraphLinks` are computed when the entries are built: check WHEN that is (at right click or at item build).
3. A field that changes only some lines (links arriving for a range, `loadedLineFlags`, contentVersion of a range that is not on the screen) →
   drop from the cache only the items whose own data changed (compare the list for that line by identity/equality), not all.
4. A field that changes the look of all lines (divineNames when it really changes a rendered line, font, layers) → full clear, as today.
Anything you can not prove from the code stays a full clear. A missed invalidation = a wrong text or a dead menu on the screen = REJECTED.

The widgets around the list (toolbar, side panes, scaffold; text_book_screen.dart:985, text_book_scaffold.dart:57) are rebuilt too: measure how much
they are of the rest after 1-4, and only if it is ≥20 ms on weak look at them.

## Same question, second place
`page_shape/simple_text_viewer.dart` (3511) and the commentary list have their own builders: only measure here; btn-comm owns them.

## Proof
- Count tests (not time): a book opened with the real bloc order of the 11 states → number of item builds. Before → after. One test per field in
  the "live" group: state changes after the item was built, THEN the menu is opened → the menu shows the new state (commentators list, enabled,
  loading, links). One test per field in group 3: only the changed line is built again and its new marker is shown.
- A drift test: every field in `TextBookLoaded.props` is classified (live / per line / full clear); a new field without a class fails the test.
- Equal pictures: the 38 visible lines after all passes, old and new code, same rendered text spans + anchors for ≥200 places: Gemara, Chumash
  with teamim, Shulchan Aruch, a personal book, a book with footnotes, a book in continuous mode, one with an inline commentary card open.
- Selection, search highlight, link highlight from a deep link, personal notes markers, plugin highlights, second window, theme change.
- The probe: ≥5 launches each side for "open text book" and "open gemara", normal and weak.

Win threshold: ≥30% fewer line builds on open AND no single UI block over 50 ms after the first content frame on weak that existed because of the
passes. If only group 2 can be done safely — do only that, with its numbers.
Deliver as in notes/btn.md section 5: branch `perf/reader-late-passes-btn-reader2`, prbody/btn-reader2-fix.
