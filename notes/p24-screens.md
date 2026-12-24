# p24-screens — opening the heavy screens and dialogs

Read notes/round24.md first. Not measured until now. Realistic data: 200 history rows, 300 bookmarks, 500 personal notes, 10 workspaces with 30 tabs each, 40 plugins installed (names only), all settings.

Measure (profile build under Xvfb if possible, otherwise widget tests: build counts + Stopwatch; median of 5): open the settings screen and move between its sections; type in the settings search; open history / bookmarks / workspaces; switch between two workspaces with 30 tabs; open the personal notes screen; open the calendar and move a month; open the tools screen; open the right-click menu over a long text line.
For each: time to the first complete frame, number of builds, DB reads, what is built but not visible (a non-lazy list, all sections at once, IndexedStack children), what is computed again on every open.

Take the best one or two. A list that is built whole although only 15 rows are visible, or data read again on every keystroke, is a typical win. Do not touch the hunks of open PRs (notes/perf-avoid-files.md). Result prbody/p24-screens-fix with the full table.
