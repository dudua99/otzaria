# btn-comm2 — what btn-comm found and did not take because of open PRs (24.12, coordinator)

`git show origin/prbody/btn-comm-fix:VERDICT.md` (table "Candidates", ACTIONS.tsv, FILES.tsv, scenario commentary_test.dart). Read notes/btn.md sections 0,
8 and 9 first: #3036 and #6319 hold nothing; ours hold only their hunks. In this order:
1. **E, page shape** (lib/text_book/view/page_shape/page_shape_screen.dart): verify at runtime with counters — a change of one column saves the config →
   `Settings.changes` → the whole configuration is loaded again and the links are refreshed a second time (1046-1047 → 407/430/489);
   `getBookLinkTargetsSummary` twice per column (646 + 2673); `getBookToc` for every pane only for the scroll bar hover label (2941; pattern 1: the
   main reader already holds its own tree). Each: number of DB statements/calls and their time on the real v44, before → after.
2. **D, columns view opens**: 11,183 widgets, 151 reader lines built, block 160 ms on normal. How many lines are visible? Which passes come after the
   first frame (same question as btn-reader2; lib/text_book/view/page_shape/simple_text_viewer.dart has its own builder at 3511)?
3. **F, commentators tab** (commentators_tab_screen.dart:763-772): a line change inside the same chapter loads the links of the whole chapter again
   (up to 3,000 lines). #8144 and #8046 touch this file: stay out of their hunks.
4. **C, one commentator on/off rebuilds the reader** (60 lines): mostly solved by btn-reader2 (activeCommentators rebuilds the selected item only) —
   measure again on its branch, do not write a second fix.
G (tzurat hadaf) needs daf data that is not in the v44 download: list only the exact lines and what to count; the coordinator runs it locally.
Quality: the columns, their order, sizes, texts, highlights and scroll sync must be identical; settings are saved exactly as today (also when two
windows are open and when the app is closed right after the change). Result prbody/btn-comm2-fix, branch `perf/page-shape-double-load-btn-comm2`.

24.12 14:05: the weak profile was wrong until now → read section 11 of notes/btn.md, merge perf/action-probe-btn (>= 68c650bb3) and measure weak again, before and after.
