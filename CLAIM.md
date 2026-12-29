claim fix-split29a
started: 2026-12-29T12:17:59Z
worker: 99-U8
instructions: notes/round29.md (split29 rules) + FIX.md
wip: wip/fix-split29a
next: setup, split printing_screen.dart and talmud_daf_view.dart
heartbeat: 2026-12-29T12:23:22Z
done so far:
- printing_screen.dart SKIPPED: open PR #3036 (מרקר מובנה) touches it.
- talmud_daf_view.dart split, 5 commits on refactor/split-a-2912 = wip/fix-split29a c9cb9daba: view 267, pager 1677, parts toolbar/zoom/context_menu/keyboard (extensions; setState methods stay in the class: invalid_use_of_protected_member in extensions).
- split_check: names 11->11, MISSING 2 = maxScale qualified as TalmudDafPagerState.maxScale (needed in extension).
next: proofs: grep counts, flutter analyze, ui_lint, full flutter test branch vs base (shards), Xvfb run.
heartbeat: 2026-12-29T12:42:29Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
progress 2026-12-29T12:46:49Z:
- proof 2 grep counts OK; token check equal.
- proof 5: tzurat_hadaf_probe on Linux/Xvfb with writeTestDb fixed-page DB (8 pages): open/flip/zoom/pan, 0 FLUTTER ERROR.
- running full flutter test branch (/tmp/t-branch.json), then base (/home/user/base).
next: main app Xvfb start, flutter analyze, ui_lint, base suite, compare, prbody.
heartbeat: 2026-12-29T12:57:32Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
heartbeat: 2026-12-29T13:12:35Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
heartbeat: 2026-12-29T13:27:39Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
heartbeat: 2026-12-29T13:42:42Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
heartbeat: 2026-12-29T13:57:46Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
heartbeat: 2026-12-29T14:12:49Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
heartbeat: 2026-12-29T14:27:52Z (loop, full flutter test running: branch then base, logs /tmp/t-*.log)
done: prbody/split29a-fix 226abf8, branch refactor/split-a-2912 c9cb9daba (2026-12-29T14:30:09Z)
