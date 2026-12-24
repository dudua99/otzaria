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


## HANDOVER 24.12 20:15 (the previous worker was stopped at 17:00Z by the usage limit; its container is gone, only what is pushed exists). Start here, do not start over.
The full progress log is claim-old/qa-btn-tabs2-2412-3:CLAIM.md. NEW RULE for every unit: push the probe scenario, the measuring script and each finished TSV to wip BEFORE the next long run (two units lost two hours of measurements tonight).
Branch perf/tab-switch-rebuilds-btn-tabs2 @ 168c68a7e (your QA commit with 2 tests is in). wip/qa-btn-tabs2 @ 340cfd4f9 has normal-qa.md, both normal TSVs, pmeasure.sh, own tests, picture hashes.
Done: 15/15 new tests (2 fail on dev), related 1,102/0 against 1,100/2, 20 pictures identical, normal 5+5: rebuilds warm switch 3/15/40 tabs -20% / -36% / -45%, close -22%.
To look at, before READY: 'switch tab 3' warm got higher: ui_block 75 -> 86 ms, reaction 180 -> 192, cpu +5%; 'switch tab 15' and '40' reaction +6% / +2%. Fewer rebuilds must not cost time: run 'switch tab 3' again, 5+5 alternating (order branch first in half of the pairs), and compare medians and the spread between launches. If it is noise, show it; if it is real, find it.
LEFT: (1) the check above; (2) weak 3+3: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/tabs_test.dart --cpu weak --runs 1 --count-builds --only 'switch tab 3,switch tab 15'; (3) prbody/btn-tabs2-qa: VERDICT + Hebrew BODY with both sides of the numbers.
