claim: qa-7883z
started: 2026-12-22T15:29:46Z
worker: 99-U8
instructions: QA.md + QUEUE line 7883z qa
wip: wip/qa-7883z (none yet)
next: read prbody/7883z-fix, check test fails on base
heartbeat: 2026-12-22T15:45:53Z
done so far: reviewed diff (savedEnabled filter is right; safe mode keeps tabs). Implementing CombinedTab pane close (orphanedPluginToolTabs expands leafPanes; closeUninstalledPluginTabs dispatches ClosePane for panes) + 2 tests. Building native assets (needs apt libgtk-3-dev).
next: run tests, base fail check, related suite branch vs base, push commit to fix/close-disabled-plugin-tabs-7883, prbody/7883z-qa
heartbeat: 2026-12-22T16:38:46Z
done so far: pushed ce3d2aed8 to fix/close-disabled-plugin-tabs-7883 (CombinedTab panes closed via ClosePane, tests: dev 10/3fail, branch 13/0). analyze/format/ui_lint clean.
running: related suite (test/tools + importers of open_tool_tab/main_window_screen + test/tabs/bloc) flutter test -j 1, branch then base
next: write prbody/7883z-qa
heartbeat: 2026-12-22T16:48:27Z suite branch running (+1509 at 9min)
heartbeat: 2026-12-22T16:59:46Z branch suite 2622/19skip/0fail; base suite running; BODY drafted
done: prbody/7883z-qa 03ca66308 (fix branch head ce3d2aed8)
