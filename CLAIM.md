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
