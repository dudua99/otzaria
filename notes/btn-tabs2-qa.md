# btn-tabs2 qa — a tab switch rebuilds only what changed (24.12, coordinator)

Branch `perf/tab-switch-rebuilds-btn-tabs2` @ 940b99432, prbody/btn-tabs2-fix (VERDICT, STALE-AUDIT.md, Q3.md, BODY). NOT by the session that wrote it. I read all the code: accepted in
principle. The only real danger is a tab in the strip that stays OLD. Try to break exactly that, in the real app and with tests, dev against branch:
1. In-place values: rename a tab, title that arrives late (book still loading, PDF page title, tool/plugin tab), split tab (title and icon of either half, swap halves, close one half),
   pin/unpin, two tabs of the same book (twin marks, also after one is closed), duplicate, colour/marks from multi-selection (Ctrl/Shift click, clear), modified-shortcut tooltip.
2. Position: drag to reorder, drag out to a window and back, close in the middle, close others, restore closed, workspace switch: neighbours' separators and the selected shape at every index.
3. Context: theme, dark mode, text size, density, language, window resize (tab width), narrow width without titles, dialog open above the strip, title bar in a second window.
4. Hover: the X, repeated closing under a still pointer, thumbnail tooltip and click on it after tabs moved, keyboard focus in the strip, screen reader names.
5. Chrome auto-hide (phone layout): bars hidden by scrolling come back on a tab change, a pane change and a screen change, and only then.
6. Callbacks keep an old `index`/`tab`: middle click, context menu "close to the right", drag start after another tab was closed.
Pictures of the strip dev = branch in 20 states (compare bytes, do not open images). Measure again 3/15/40 tabs, normal ≥5, weak ≥3 launches, nothing else running.
analyze, format, ui_lint, related suites, merge-tree with the open PRs. BODY in Hebrew: short, first what the user feels, then one table. `Refs #1692`. Result prbody/btn-tabs2-qa.
