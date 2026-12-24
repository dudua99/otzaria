

## HANDOVER 24.12 20:15 (the previous worker was stopped at 17:00Z by the usage limit; its container is gone, only what is pushed exists). Start here, do not start over.
The full progress log is claim-old/fix-btn-nav2-2412-3:CLAIM.md. NEW RULE for every unit: push the probe scenario, the measuring script and each finished TSV to wip BEFORE the next long run (two units lost two hours of measurements tonight).
Branch perf/side-pane-reader-rebuild-btn-nav2 @ d04065d5c. Everything is measured except one weak pair:
- open nav panel: normal rebuilds 15,756 -> 12,614, ui_cpu 751 -> 607 ms; weak (warmed) 14,912 -> 12,487, ReaderLineBlock 168 -> 0, times within noise.
- open commentary panel (warmed): 8,641 -> 6,647, lines 163 -> 0; the CPU tail appears on both sides (pooled ui_cpu 485 before / 268 after) -> no regression.
- drag nav panel edge, normal 5x3: rebuilds 15,008 -> 9,082 (-39%), ReaderLineBlock 488 -> 1, ui_cpu 1,337 -> 811 ms, frames 28 = 28.
- tests: 91 files importing the reader screens: branch 1,158/0, base 1,156/2 (the two new ones); analyze, format, ui_lint clean; no new conflict with #8144 #8120 #8114 #7939 #6319 #3036.
LEFT: (1) weak 'drag nav panel edge' before/after, 3 launches a side (the action must be added again to nav_test.dart: 40 width changes, one per frame); (2) prbody/btn-nav2-fix: VERDICT + Hebrew BODY + FILES.tsv/ACTIONS.tsv. About one hour. Do not repeat the rest.
