# btn-reader3 — scrolling a long book: every batch of text or links rebuilds all visible lines (24.12, coordinator)

Continues btn-reader2 (branch `perf/reader-late-passes-btn-reader2` @ defe206010 or its QA head — build on top of it). What it left as "full clear":
contentVersion/content (3 passes at open), links/linksByLine (1), book (1). The same two happen DURING SCROLLING: content comes in ranges
(`_applyContentRanges`, text_book_bloc.dart:2712) and links in windows (`_onUpdateLinks`, 3742) → `_readerItems.clear()` → ~49 lines are built again in
one frame, in the middle of the scroll. On a weak computer that is a frame of 70-100 ms: the scroll jumps.

1. **Measure first** (decides if the unit goes on): scroll wheel and page down through 2,000 lines of a Gemara, Shulchan Aruch (many links) and a
   20,000-line book: how many content/links states arrive, line builds, frame build times (FrameTiming), normal and weak; how many of the rebuilt
   lines were already on the screen with the same content and links. Below 20% waste → SCOUT DONE.
2. Links: `state.linksByLine[line+1]` (compare with listEquals; are the Link objects kept by `retainLinksNearLines`/`mergeLinksByIdentity`?) — and
   what else a line reads: `_anchorStyles(state)` is computed from ALL links (a style index by order of commentators): when the map changes for a
   commentator that the line shows, the line must be rebuilt; `numberedNoteLinks`; the menu's `hasParagraphLinks` (live, at right click).
3. Content: `widget.content` is a key of `_memoReader` (splited_view_screen.dart:610) and becomes `CombinedView.data`, so a new list means a new widget
   → `build` → clear. Which line's text really changed? Loaded lines never change except by a display patch. A way: the item compares its own raw
   lines (and `loadedLineFlags` of its lines, its segment, headings/markers of that line). In continuous mode a new range can change the segments.
   Do not touch text_book_bloc.dart (5 open PRs).
4. Book (heCategories): what inside an item reads `state.book`? If only id/title/source → compare these.
Rules: notes/btn.md section 0, notes/btn-reader2.md "Proof" (same equality tests + scroll: after 2,000 lines of scrolling the visible lines are equal to
a fresh reader at that place). Reading position must not move by a pixel (test/…/reading anchor tests).
Win: ≥30% fewer line builds while scrolling and no frame build over 50 ms on weak caused by a batch. Result prbody/btn-reader3-fix, branch
`perf/reader-scroll-batches-btn-reader3` on top of reader2.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.

## HANDOVER 24.12 14:45 (the run was stopped by the 5-hour usage limit; its container is gone, only what is pushed exists)
Nothing measured yet. DECISION (coordinator): btn-reader2 gets no PR of its own. Its QA measured the real app: opening בראשית 217 -> 179 line builds (-17%), all widgets
19,469 -> 16,753 (-14%), ברכות no gain, times within noise; no quality problem was found (code review of kept items clean, per-line comparison 2.6-3.6 ms for
80 lines with real link counts). So: build here on perf/reader-late-passes-btn-reader2 @ defe206010, find why the real app still rebuilds in passes the unit test
does not show (parent rebuilds? `_readerItems` cleared elsewhere? see fix-btn-readerA: exitSelectionMode notified for nothing), and measure BOTH together on scrolling and on
opening. One PR for both if the real app shows >= 30% fewer line builds, or >= 20 ms less UI-thread CPU per action; otherwise neither, SCOUT DONE.
The equality dump of reader2 (200 places) finished for the branch only; scenarios are in wip/qa-btn-reader2. Repeat it on the final head, both sides.

## COORDINATOR 24.12 17:10 — btn-readerA joins this PR
perf/reader-click-btn-readerA @ fd68bff32 (test e7a37a7de + 2-line fix: `exitSelectionMode` notifies only when something changed) is reviewed and accepted: a line click builds
3,250 → ~1,600 widgets, a right click 3,619 → 1,983 (0 lines rebuilt). Take its two commits as they are into the final branch, before yours, and measure all together
(line click, right click, scrolling, opening): one PR "the reader rebuilds only what changed". If your own part does not pass, readerA still goes out alone — say so in VERDICT.
Finding of btn-nav2 that belongs to the same subject: opening the navigation panel only changes the reader's width, but 166 lines are built again, about 3/4 of them off screen
(claim/fix-btn-nav2). If your change also removes that, show the number; do not start a new direction for it.
