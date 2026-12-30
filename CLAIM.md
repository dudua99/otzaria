claim: fix-flaky30
started: 2026-12-30T13:25:53Z
worker: 99-U8
instructions: WORKER.md + notes/pal30.md section flaky30 + FIX.md
next: branch test/flaky-3012 from upstream/dev, fix settle() in printing_screen_divine_names_test + pumpFormatUntil in find_ref_format_safety_test, prove 20x under stress
progress 2026-12-30T13:39:15Z: branch test/flaky-3012 @ 6c68133b7 (2 commits); dev under stress-ng 4 cpu 20/20 pass (not reproduced); next: harsh load (taskset one core + stress on it) before/after
