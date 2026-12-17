2026-12-17T22:54:08Z worker 00-F: fix-7715 (multi-window: close emptied secondary window; allow dragging single tab of secondary window)
instructions: FIX.md + notes/7715.md
wip: wip/fix-7715 (none yet)
next: setup flutter, read code, failing test
2026-12-17T23:05:16Z heartbeat: wip/fix-7715 a530f935c = failing tests (6 fail on dev 796a8aa69: test/navigation/tab_context_menu_test.dart group #7715, test/core/windowing/multiview/in_process_tab_drop_test.dart group #7715). branch fix/close-emptied-window-7715
next: fix — InProcessTabDrops.removeMovedTabs(source,bloc,tabs) closes emptied view window (requestClose after removal); single tab draggable in view window strip (buildTabsReadingTabStrip); CrossWindowTabDrag: single tab of view window never opens new window
2026-12-17T23:08:09Z heartbeat: fix e7a52f166 on wip/fix-7715 (targeted 50/50 pass). next: related suites branch vs base (list: grep importers of 4 touched files + test/core/windowing/**), ui_lint, merge-tree, prbody
2026-12-17T23:18:28Z done: prbody/7715-fix b612500 (branch fix/close-emptied-window-7715 @ e7a52f166, READY)
