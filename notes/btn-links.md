# btn-links — right click → "קישורים" freezes the app (24.12 23:30, coordinator)

Read first: notes/round24.md (all "Review lessons"), notes/btn.md section 0, prbody/btn-readerB2-fix (VERDICT, rb2-*.tsv, readerb2_test.dart).
Base: upstream/dev (6bd20bed10 or later: #8160 #8203 #8205 #8207 are merged). Tool: perf/action-probe-btn (latest), `_settledBook` before the action.

## Proven
בראשית line 2 has 946 links → 72,801 widgets in ONE frame: normal 435-536 ms frame / 0.65 s block, weak 1.7-2.3 s frame / 2.2-2.9 s block. A normal Torah verse (59 links, p90 165) is over the frame budget on weak too.
Every row is built at once (`_buildSubmenuChildren`, packages/otzaria_context_menu/lib/src/context_menu_entries.dart) and Flutter's SubmenuButton lays all of them out in a Column in an IntrinsicWidth.

## Goal
The menu opens at once (weak: longest frame < 50 ms for 946 links, widgets built independent of the number of links), and NOTHING the user sees or does changes: same width, same rows, same heights, same scrollbar, same place, same keyboard, same hover preview, same screen reader labels. Any doubt = rejected.

## Direction (prefer A; B only if A is impossible, say why)
A. Keep Flutter's menu panel, scroll view, scrollbar and keyboard code exactly as they are. Only in a submenu with more rows than a threshold (choose by measurement, ~40-60; below it the code path does not change at all): a leaf row outside the visible area (+ about one screen) is a cheap placeholder with the EXACT height of a row, and the real row is built when it comes near the visible area. A row that was built stays built while the menu is open.
   - Width: today the panel is as wide as its widest row. The placeholders must report the same intrinsic width as the real row. The package already measures labels in batches (menu_rows.dart, `_kLabelsPerMeasurement`; menu_metrics.dart): use it. Do not write a second measurement.
   - The label of a link row changes when `link.displayReference` arrives (FutureBuilder in lib/widgets/misc/link_context_menu_entry.dart), and today the panel width follows. It must follow at the same moments for rows that are not built. If that costs too much, prove on at least 200 real lines (many books) that the width is the menu's maximum anyway above the threshold; otherwise choose the threshold so that this is true, or keep today's path for the rest.
B. One menu child with a fixed-extent list inside. This replaces scrolling, scrollbar and keyboard scrolling: riskier.

## Also check (measure first)
- `_LazyAppSubmenuButtonState.initState` builds the children after the MAIN menu opens: `buildLinkContextMenuEntry` starts `link.displayReference` for every link, i.e. up to 946 DB lookups at EVERY right click on such a line, also when nobody opens "קישורים". How long is the DB worker busy, does it delay "מפרשים" or a scroll? One batched read, or reading only what the rows near the visible area need, is allowed only if a label never appears later than today.
- The same component is used by: the page shape view (simple_text_viewer.dart), PDF (pdf_context_menu_builders.dart), target_line_links_service.dart, tab_context_menu.dart. All must stay the same.

## Proof
1. Pixels (compare by count, never open an image): dev against branch, for lines with 5, 59, threshold-1, threshold+1, 165, 374, 946 links: just opened; 200 ms later; scrolled to the middle and to the end (wheel, scrollbar drag); window 1280x800 and 800x600; text scale 1.0 and 1.5; dark theme; menu opening to the right and to the left.
2. Keyboard: Down x N past the visible area, Up from the first to the last, End/Home/type-ahead if they exist today, Enter opens the right link, Esc. The same sequence on dev and branch must give the same highlighted label at every step.
3. Mouse: click on a row in the middle after a fast scroll opens the right link; hover preview shows the right link; right-click row actions (if any).
4. `childrenRefreshStream` arriving while the submenu is open and scrolled: same rows, same scroll place as dev.
5. Semantics tree: same labels and count while scrolling to each row as dev (or say exactly what differs).
6. Kept closures (lesson of #8207): a placeholder must not capture a whole reader state.
7. Permanent tests in packages/otzaria_context_menu/test: number of built rows is bounded for 1,000 entries; width equals the width of the full build; keyboard walk through all rows; below the threshold the tree is unchanged.
8. Weak + normal, interleaved, 4+4 launches: "links submenu" for 946 / 165 / 59 links, plus right click → main menu and "מפרשים" (must not get worse).

Push scenario, scripts and each finished TSV to wip before the next run. Branch perf/links-submenu-lazy-btn-links. Result prbody/btn-links-fix: VERDICT.md (first line READY / PARTIAL / SCOUT DONE), BODY.md (Hebrew, short, for the maintainers). `Refs #1692`. No PR, no comments.

## Added 00:05 (25.12) - for the QA of btn-links (coordinator)
perf/context-menu-panel-once-btn-readerA2 @ 17eb8f082 (prbody/btn-readerA2-fix, same package, +9 net: the panel of every context menu is built once instead of twice) goes out in the SAME PR. I read the diff: the position code and the fields are unchanged, the panel does not depend on its final place. QA of both together, on one branch perf/context-menu-btn-links-qa = btn-links + the 2 commits of readerA2:
- Its own series was not interleaved and the reaction times came out higher (normal 101 -> 118 ms, weak 116 -> 153 ms, "noise"). Settle it: interleaved dev / branch, 8 launches a side, weak and normal, right click on a line in בראשית: reaction, content, ui_cpu, longest frame. Worse in the median AND the minimum = NOT READY.
- Window made smaller while the menu is open and a deferred entry arrives after that: the menu's maximum height was computed again on dev at the second build. Same result on the branch, or the menu closes on both.
- Theme change with the menu open; menu near each of the 4 edges; touch (placeMenuAwayFromFinger); a menu with a deferred entry; opening a second menu while the first is open; the region disposed while the post-frame callback waits (no use of a disposed ValueNotifier).

## Added 00:16 (25.12) - placeholders are allowed to be O(N) only if they are cheap; better: two spacers
The measure that counts is the longest frame on weak (< 50 ms for 946 links), not the number of widgets. If one placeholder per row is still too much: all rows have the same height, so ALL rows above the built window can be one SizedBox(height: n * rowHeight) and all rows below another one. Then the tree is O(visible) and Flutter's panel, scroll view and scrollbar stay as they are. The width comes from the batched label measurement, given to one of the spacers. Keep the keys of the built rows, so a row does not lose its state (hover, highlight) when the window moves; never remove a row that is hovered, highlighted by the keyboard, or has an open preview.
