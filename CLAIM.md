claim fix-seg8493
start: 2026-12-29T21:56:54Z
worker: 99-U9
instructions: FIX.md + notes/new29d.md section seg8493
next: read notes
heartbeat: 2026-12-29T22:11:21Z
wip: wip/fix-seg8493 7e1782bed
done so far:
- failing test (page_shape_settings_panel_narrow_test.dart group 8493) fails on dev at width 298/318 scale 1.0, 318 scale 1.15; passes with fix
- root: _labelFits measured after narrow layout; minIntrinsicWidth after narrow layout = broken piece (Skia)
next: related tests branch vs base, analyze/format/ui_lint, merge-tree, prbody
done: prbody/seg8493-fix b91b522 (branch fix/segmented-label-word-break-8493 @ 7e1782bed)
