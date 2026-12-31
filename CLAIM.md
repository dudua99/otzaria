claim: fix-speed41
worker: 00-D
start: 2026-12-31T23:12:55Z
instructions: notes/round29.md perf29 rules + notes/dec31.md section speed41 / speed42
plan: calendar opening / next month / next day on one core: count builds, zmanim computations, DB reads; counting test per change
heartbeat: 2026-12-31T23:24:03Z probe test/zz/cal_probe_test.dart (local) builds by type for open/next month/next day
heartbeat: 2026-12-31T23:36:35Z
findings (widget probe test/zz/cal_probe_test.dart + cal_open_probe_test.dart, local; 1400x900):
- open 9,263 builds; HoverableDayCell subtree 6,384: grid rebuilt every frame (921 builds/50ms frame, 6 frames) while AdaptiveSidePane slides in (AnimatedContainer/TweenAnimationBuilder) -> CalendarMainPanel LayoutBuilder (calendar_main_panel.dart:48) rebuilds whole grid each frame. Matches ~16,000 unattributed widgets of btn-tools1b real-app open.
- next month ~4,000 (grid 2,135 legit, bells AppIconButton ~600, BarButton 350, events panel 199)
- next day ~1,700 (bells ~600 = C3, BarButton 350 = C1 of btn-tools1b, events panel 199)
next: try CustomSingleChildLayout instead of LayoutBuilder in CalendarMainPanel._buildPanel; count per-frame builds during side-pane slide
heartbeat: 2026-12-31T23:39:30Z
wip: wip/fix-speed41 ad8b95165 (= perf/calendar-3112: test b68835523 fails on dev 42 vs 0, change ad8b95165 CustomSingleChildLayout in CalendarMainPanel)
next: test/tools/calendar branch vs base, probe numbers 16ms frames 3 runs, analyze/format/ui_lint, merge-tree, prbody/speed41-fix with TABLE.tsv
done: prbody/speed41-fix d069c7c80 (branch perf/calendar-3112 @ ad8b95165) 2026-12-31T23:46:34Z
