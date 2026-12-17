claim fix-7690 (worker 00-W3)
claimed: 2026-12-17T19:32Z
heartbeat: 2026-12-17T19:47:48Z
instructions: FIX.md + notes/7690.md
wip: wip/fix-7690-b 286767250 (history rewritten after test fixup; wip/fix-7690 is obsolete). Final branch pushed: fix/tab-drag-no-activate-7690 286767250
done so far:
- cause: spring-open dwell timer (kTabSpringOpenDelay 400ms, 9b041b672) in reading_tab_strip.dart _updateSpringTarget activates the tab under the pointer during a tab drag; since b76092d27 (#7121 Chrome-like in-strip drag) the dragged tab covers the pointer so every pause over a neighbour's original slot activates it
- fix = remove spring-open entirely (onSpringOpen, timer, _tabAt, tabIndexAt; tab_context_menu onSpringOpen: activateTab)
- tests: custom_title_bar_test '...(issue #7690)' + reading_tabs_side_panel_test '...(issue #7690)'
- env: needs apt libgtk-3-dev for super_native_extensions native build
next: exact suite counts branch vs base (base running in ../base, branch rerun after), then BODY/VERDICT -> prbody/7690-fix
