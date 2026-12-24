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
progress 2026-12-24T22:05:07Z:
- wip/btn-links bb0c77fa5: + semantics commit 1b2ab6c37 + app-theme pixel test bb0c77fa5
- package suite branch 203/203 vs base 191/191; app related tests (45 files) branch 776 pass + new 3, base 776 pass; new tests fail on dev (count)
- widget bench (package test env, median of 6): 946 rows: built 37,927 -> 13,337, first frame 1614 -> 941 ms (debug); 165: 6,687 -> 3,184; 59 unchanged
- merge-tree: clean vs dev, PR 8156/3036 touch the package: no conflict
- probe: env + library ready; running /tmp/w/probe/run.sh (readerb2_test.dart 'links submenu,commentators submenu', --count-builds) base normal first
next: probe base/branch normal (+weak if time), then prbody/btn-links-fix (VERDICT likely PARTIAL: widgets still O(N) placeholders)
heartbeat: 2026-12-24T22:16:12Z (loop; probe setup/build running)
heartbeat: 2026-12-24T22:34:42Z (loop; probe runs)
done: prbody/btn-links-fix 622d51bdb (PARTIAL), branch perf/links-submenu-lazy-btn-links bb0c77fa5 2026-12-24T22:36:23Z
