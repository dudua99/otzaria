claim btn-links
time: 2026-12-24T21:24:07Z
worker: U1 (99-U1)
what: perf btn-links per notes/btn-links.md
instructions: WORKER.md + notes/round24.md + notes/btn.md s0 + notes/btn-links.md
wip: wip/btn-links (none yet)
next: setup, read btn-readerB2 results
wip: wip/btn-links 5279a6158
done so far:
- branch perf/links-submenu-lazy-btn-links (local) = wip/btn-links: d3c72a902 test (fails on dev: 1001 MenuItemButtons for 1000 rows), 5279a6158 fix (lazy rows > 60 entries in _buildSubmenuChildren, placeholder = same geometry/pixels; lazy_menu_rows.dart)
- package test long_submenu_lazy_rows_test.dart 12/12 on branch; on dev 6 pass / 6 fail (count + 5 pixel-equality need lazy)
- mutation check: 1px change in placeholder fails all 5 pixel tests
next: package full suite branch vs base; app tests importing context menu; widget-count/time numbers for 946/165/59 rows; prbody
heartbeat: 2026-12-24T21:35:19Z
