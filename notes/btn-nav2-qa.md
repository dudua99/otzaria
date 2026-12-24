# btn-nav2 qa — opening/dragging a side pane no longer rebuilds the reader's lines (24.12 20:55, coordinator)

NOT by the session that wrote it (99-U7, 99-U9, 99-U1). Branch perf/side-pane-reader-rebuild-btn-nav2 @ d04065d5c (one lib file, +7 net). Read prbody/btn-nav2-fix (VERDICT, BODY) first.
I read the whole diff: correct and small. The rule that applies is notes/btn.md "a very small change that removes a proven needless rebuild", so no weak gain is needed.
But one doubt is left and a doubt = rejected: the weak drag, ui_cpu pooled 670 -> 782 ms and ui_block 97 -> 108. Settle it:
1. **Weak, interleaved** (dev, branch, dev, branch ... in ONE container, at least 8 launches a side, `--cpu weak --warm 2`): 'drag nav panel edge', 'open nav panel', 'open commentary panel', close of each.
   Report median and minimum of ui_cpu, max_build, ui_block, reaction. Not worse in any = pass. Worse in the minimum AND the median = NOT READY, find why (less work must not cost more).
   Push scenario + script + each finished TSV to wip before the next run.
2. **Pixels**: the same place in בראשית, ברכות and שו"ע, branch against dev: pane closed, open, dragged to narrow / wide, closed again; with the text width setting off, on (narrow) and changed while the pane is open;
   preview mode (search result preview); split view; inline section headings above a line. Compare by pixel count only, never open an image.
3. **Stale lines**: open the pane, then change font size / nikud / highlight / commentators / note on a visible line, close the pane: every visible line equals a fresh reader at the same place.
4. Selection across lines while the pane opens; Ctrl+C gives the same text as dev. Context menu after open/close.
5. merge-tree with perf/reader-rebuilds-btn-reader3-qa (same file): if it conflicts, write the resolved hunk into the BODY; the branches go out separately.
6. analyze, format, ui_lint, test/text_book -j 1.
BODY: keep prbody/btn-nav2-fix:BODY.md, shorten it, put the interleaved weak numbers in, honest that weak times do not improve if they do not.
Title: "ביצועים: פתיחת חלונית צד או שינוי רוחבה אינם בונים מחדש את שורות הקורא". `Refs #1692`. Result prbody/btn-nav2-qa.

## Added 23:15 (24.12) - #8205 is MERGED (dev af7461fdb7), the branch now conflicts in ONE hunk
Do not stop the weak series for this. Before the verdict, rebase onto dev and push the result as perf/side-pane-reader-rebuild-btn-nav2-qa:
- Drop the branch's own `state.copyWith(showLeftPane: previous.state.showLeftPane)` hunk in buildOuterList and keep dev's `_withLineScopedFields(previous.state, state), state`.
- Instead add one line to `_withLineScopedFields`: `showLeftPane: current.showLeftPane,` (comment of at most one line: the pane changes only the width; the items adapt in layout). Same meaning, smaller diff.
- The rest (LayoutBuilder inside the settings BlocBuilder, twice) merges cleanly.
- After the rebase: the new test must fail on dev and pass on the branch; test/text_book -j 1; one short normal --count-builds of open / close / drag against dev af7461fdb7 (the lines rebuilt number is what the BODY claims). The weak series on the old base stays valid.
