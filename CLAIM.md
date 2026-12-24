claim fix-btn-readerA2 — worker 99-U7, 2026-12-24T20:13:07Z (takeover of the HANDOVER in notes/btn-readerA2.md; previous log claim-old/fix-btn-readerA2-2412-3)
wip: wip/fix-btn-readerA2 @ 8d003417a
instructions: notes/btn-readerA2.md + notes/round24.md + notes/btn.md (0, 8, 9, 11)
done so far: -
next: worktree = upstream/dev + perf/reader-click-btn-readerA + probe tools; build a2_test.dart, first normal run
NOTE: this run has ~40 minutes left; will write interrupted: + next: before stopping
wip: wip/fix-btn-readerA2 541ffc43e
done so far: measuring tree built (dev 1df534c09 + readerA fd68bff32 + probe 6c34de0b1); normal 1 launch: next chapter 4,571 rebuilds, previous chapter 2,658, context menu 2,348; next/previous section FAIL in the scenario (Bad state: No element). Details: NOTES.md section 99-U7 on wip.
interrupted: 2026-12-24T20:32:32Z run time limit of the scheduled worker (3 h) — take over immediately
next: fix the section actions in a2_test.dart; find what the 2,348 rebuilds of a right click are (app log of --count-builds); weak run; continue the ledgers from lib/book_common/range_edit/text_range_edit.dart

takeover: 2026-12-24T20:38:19Z worker 99-U9 from claim-old/fix-btn-readerA2-2412-4 @ 9a3d86db1 (interrupted: handover)
wip: wip/fix-btn-readerA2 541ffc43e
next: read notes/btn-readerA2.md HANDOVER, rebuild measuring tree, fix section actions in a2_test.dart
heartbeat: 2026-12-24T20:41:10Z setup running: flutter 3.50.1 /opt/flutter, probe env, library v44 download; tree = upstream/dev f5804bbf2 + merge of PR #8205 (844c5bac1) + probe tools + a2_test.dart (local, /tmp/w/a2)
instructions: notes/btn-readerA2.md + notes/round24.md + notes/btn.md (0, 8, 9, 11)
next: fix section actions in a2_test.dart, --count-builds normal on context menu, then ledger from text_range_edit.dart
heartbeat: 2026-12-24T20:57:21Z
done so far:
- scenario fixed (no nav actions: btn-nav4; expect = commentators entry; 'העתק' text does not exist) wip/fix-btn-readerA2 @ 46ad6556a
- right click on a line (normal, 1 launch, --count-builds): 2,348 widgets, ALL inside the menu overlay (no reader lines)
- ROOT: packages/otzaria_context_menu/lib/src/context_menu_region.dart: the panel is built hidden to measure, then _repositionContextMenuWithinOverlay does markNeedsBuild on the whole OverlayEntry -> every item built twice (unit test: 10 icon builds for 5 items on dev)
- fix + count test on wip/fix-btn-readerA2-branch @ 45a20517c (base upstream/dev f5804bbf2): ValueListenableBuilder for offset/visibility only; package suite 192/192 pass
next: baseline probe running (TAG=base1, /tmp/w/wip/run-u9/a2run.sh); then apply 45a20517c onto /tmp/w/a2, TAG=after1; 5 runs each side normal+weak; app tests that touch menus
heartbeat: 2026-12-24T21:11:48Z
- counts (normal, --count-builds, run-u9/base1 + after1 on wip): context menu 2,348 -> 1,480 widgets; commentators submenu 4,130/4,140 (unchanged, content of ~50 commentators); click line 1,570/1,570
- app tests touching menus (85 files) on the fix branch: 1413 pass (2 'failures' are helper files without main)
- running: /tmp/w/wip/run-u9/timing.sh (5 launches each side, normal+weak, only 'context menu'), ~40-60 min
next: compare_action_probe.py medians; then BODY/VERDICT/FILES/ACTIONS; branch perf/context-menu-panel-once-btn-readerA2 from 45a20517c
heartbeat: 2026-12-24T21:18:20Z timing.sh running (after-normal)
heartbeat: 2026-12-24T21:26:36Z
- branch pushed: perf/context-menu-panel-once-btn-readerA2 @ 17eb8f082 (test fb2d21b3c fails on dev 10 vs 5, passes with fix; analyze clean)
- timing after normal+weak saved on wip run-u9/timing; before normal running, then before weak
- prbody draft in progress (BODY/FILES/ACTIONS)
next: compare medians, write prbody/btn-readerA2-fix
heartbeat: 2026-12-24T21:32:32Z before-weak running; normal wall-clock = noise (raster), next: per-frame build sum (local probe log) weak before/after
heartbeat: 2026-12-24T21:42:27Z timing2.sh running (weak, frame build sums, before then after)
heartbeat: 2026-12-24T21:50:43Z timing2 after-weak running
done: prbody/btn-readerA2-fix 20a64a8 (READY, perf/context-menu-panel-once-btn-readerA2 @ 17eb8f082; ledgers PARTIAL, continue from commentary_copy_guard.dart) 2026-12-24T21:55:02Z
