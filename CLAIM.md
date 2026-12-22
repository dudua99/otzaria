claim: fix-7855b
worker: U10
time: 2026-12-22T15:01:29Z
instructions: FIX.md + notes/rest22.md (7855b) + notes/in/7855.md
wip: wip/fix-7855b 91df055a3d
done so far:
- test 8a447f050 test/widgets/lists/nav_tree_level_guides_test.dart: dev 1/5 pass (4 fail), branch 5/5
- fix: NavTreeTile.heading draws a thin outlineVariant line per ancestor level (painter in _NavTreeRowSurface); merge-tree vs PR #8033 clean
next: suites branch/base, ui_lint, real Linux shots per notes/linuxshots/SHOTS.md (light/dark, 3+ levels), result prbody/7855b-fix
heartbeat: 2026-12-22T15:20:54Z (loop; shots build/run /tmp/w/shots/run.sh)
done: prbody/7855b-fix b7584b3d23 (2026-12-22T15:27:57Z) — READY feat/nav-tree-level-guides-7855 @ 91df055a3, shots qa-shots/7855b-real @ cdbd207cc
