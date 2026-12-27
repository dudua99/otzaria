claim: btn-tools2b
worker: 00-W4
instructions: WORKER.md + FIX.md + notes/round24.md + notes/btn.md + notes/win-hidden.md + prbody/btn-tools2-fix VERDICT + wip/fix-btn-tools2 NOTES.md
wip: wip/fix-btn-tools2b (not yet)
done so far:
- 05:20Z env ready (probe env, flutter 3.50.1, library v44 + index in ~/.cache/otzaria-real-library)
- JIT harness: aramaic per-open data work (buildAramaicRows+merge+sort over 11,356 entries) 15-40 ms JIT
next: profile build of dev + cpuprof.py on 'open aramaic dictionary'
heartbeat: 2026-12-27T04:59:37Z
- 05:14Z dev normal profile (cpuprof): aramaic open frame work ~94 samples: build 36 (screen merge+sort 11), layout 33, semantics 31, paint 13, microtask buildAramaicRows 10. tikkun cold build 91, warm 75-107.
- wip/fix-btn-tools2b: f30a494cc test, then fix (browse list in AramaicIndex, built in isolate). 186 tests aramaic+dictionary pass.
next: profile build of branch (worktree /tmp/w/probeb), 5 interleaved runs dev/branch normal+weak for aramaic; then tikkun analysis (row heights vs rowPitch for estimate exactness)
heartbeat: 2026-12-27T05:14:09Z
- 05:18Z branch bundle /tmp/w/bundle-br, dev /tmp/w/bundle-dev; first branch run aramaic build 15-30 ms vs dev 39-57.
- RUNNING: bash /tmp/w/interleave.sh normal 5; then weak 5 (script copies bundle per side, --only 'open aramaic dictionary' --warm 3 --no-build). Re-run: same script, scenario = wip/fix-btn-tools2 tools2_test.dart
- tikkun target 2 decision: NOT done. reason: first frame with only visible lines = unbuilt rows get estimated extent (package _defaultItemExtentEstimate); rows have only minHeight rowPitch (reader_row.dart:340) + SpecialRow, so no exact estimate; package delays cache area only on fast scroll (render_object.dart:2325).
next: wait interleave, compare_action_probe.py, related tests base/branch counts, BODY/VERDICT
heartbeat: 2026-12-27T05:33:59Z (loop)
heartbeat: 2026-12-27T05:49:02Z (loop)
