# btn-reader3 qa — the reader rebuilds only what changed: one PR from three units (24.12, coordinator)

NOT by a session that wrote one of them. Make `perf/reader-rebuilds-btn-reader3-qa` = upstream/dev + btn-readerA (2 commits, fd68bff32) + btn-reader2 (2, defe206010) + btn-reader3 (2, 63ebf511d),
rebased, no merge commits. prbody: btn-readerA-fix, btn-reader2-fix + -qa, btn-reader3-fix. I read all the code; accepted in principle.
1. **Is it felt?** On normal the times are inside the noise; the count of rebuilt lines fell by 61-76%. So the weak pair decides how the PR is presented: `--cpu weak --runs 5 --warm 0`, scroll ברכות and
   שו"ע, open a book, line click, right click: ui_cpu, max_build, frames > 32/50 ms, dev against the combined branch. If nothing at all is better on weak, say so plainly:
   then only the smallest parts go out (readerA + the one-line currentTitle).
2. **Stale lines** are the danger. After each of these the visible lines must equal a fresh reader at the same place (all texts per line, not one — fix the harness as btn-reader3 says):
   scroll 2,000 lines; change commentators; note added/edited/deleted on a visible line; highlight; search term typed/cleared; font size, nikud, holy-name style, line numbers;
   edit of a personal book; links loaded late; correction; workspace change; back/forward; selection across lines during scrolling; Shift+click after a plain click; Esc after a drag.
3. The context menu reads the live state: right click right after opening (commentators not loaded yet), again after they loaded; on a line with/without links; in split view; in preview.
4. משנה ברורה: differences that also exist on dev → if real (not the harness), write them as a separate finding with the smallest reproduction.
5. analyze, format, ui_lint, whole test/text_book, merge-tree with the open PRs.
BODY in Hebrew, short, honest about the times. Title: "ביצועים: הקורא בונה מחדש רק שורות שהשתנו". `Refs #1692`. Result prbody/btn-reader3-qa.

## Weak numbers that arrived after this note was written (17:32, prbody/btn-reader3-fix)
ברכות only, 5+5 launches, --cpu weak, dev -> branch: ui_cpu 10,471 -> 9,666 ms (-8%), max_build 175 -> 132 ms,
ui_block 326 -> 345 ms, frames >50 ms 409 -> 413. One branch launch was an outlier (105 s scroll).
QA must: (1) repeat the weak pair on ברכות, at least 7+7, interleaved, and explain or reproduce the outlier;
(2) measure שו"ע on weak too (never measured, the biggest drop in builds); (3) if weak shows no gain beyond noise,
say which of the parts (readerA / reader2 / reader3) carries the gain, so that only the smallest useful part goes to a PR.
