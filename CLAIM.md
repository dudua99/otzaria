claim: fix-7119z
time: 2026-12-22T14:48:02Z
worker: 99-U9
instructions: FIX.md + notes/DIG22.md + notes/in/7119.md
wip: wip/fix-7119z (test on fix/tab-drag-return-to-strip-7119)
done so far:
- mapped symptoms: old sticky _leftStrip (notePointerLeftStrip) + approach band (28px) inside top strip -> handoff on return; dev ea78a9900/36909a0a5 gate resets
- added unit test in test/core/windowing/cross_window_tab_drag_test.dart
next: run test on dev, run equivalent on 36909a0a5^ (expect handoff), write VERDICT
heartbeat: 2026-12-22T14:57:05Z
done: prbody/7119z-fix 337ed13 (2026-12-22T15:01:36Z)
