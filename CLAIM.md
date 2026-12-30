claim fix-perf30-first2
time: 2026-12-30T03:57:19Z
worker: 99-U7
what: continue perf30-first (wip/fix-perf30-first @ c74dbeba6) per notes/round29.md perf29 rules + notes/new29d.md section perf30-first
wip: wip/fix-perf30-first2 (from wip/fix-perf30-first c74dbeba6)
instructions: notes/round29.md perf29 rules + notes/new29d.md perf30-first + NOTES.md on wip
done so far:
- find-ref first vs second (U10, JIT): ~110ms gap, no action unless AOT shows otherwise
next: env setup running (setup_linux_probe_env.sh, Flutter 3.47.9, fetch_real_library.sh --with-index v44); then profile build + first-use scenario (search, book open, commentary, settings, find-ref)
heartbeat: 2026-12-30T03:58:25Z
wip: wip/fix-perf30-first2 478e864 (first_test.dart = scenario)
done so far:
- env: setup_linux_probe_env.sh OK, stock Flutter 3.50.1 (3.47.9 too old), library v44 + index in ~/.cache/otzaria-real-library
next: profile build running: tool/perf_probe/run_action_probe.sh --scenario integration_test/action_probe/first_test.dart --cpu normal --runs 1 --warm 2 (tool files from origin/perf/action-probe-btn, not committed); then --only per action, 5 runs each
heartbeat: 2026-12-30T04:04:43Z
done so far:
- profile build OK (stock Flutter 3.50.1). Smoke: find-ref cold content 612ms vs warm 537-640ms in the app = no first-use gap
- text search NOT measurable: v44 prebuilt index is the old tantivy layout at index/ root; dev (since #8213) reads index/library -> "אינדקס החיפוש לא קיים"
next: running /tmp/w/runall.sh = --only per action, 5 launches, warm 2 (book open, commentary, settings, find-ref) -> /tmp/w/ap/normal_*.tsv
heartbeat: 2026-12-30T04:15:25Z
done so far:
- normal (4 cores), 5 launches each, content_ms median cold vs warm: book open 476 vs 347; settings 210 vs 147; commentary 92 vs 78; find-ref 612 vs 537-640 (no gap). All gaps < 300ms on normal
next: /tmp/w/run2.sh: weak (1 core 40%) book open / settings / find-ref (+ commentary weak already: 131-246 cold vs 94-282 warm after the first launch)
heartbeat: 2026-12-30T04:34:12Z
wip: wip/fix-perf30-first2 9945bc4
done so far:
- weak (1 core 40%): book open cold 797-1339 (median 1050) vs warm 398-801 (~540) = gap ~500ms > 300 -> attribute; settings ~390 vs ~300; commentary ~190 vs ~120 (run1 outlier)
next: rebuild with TLWIN marks, profile cold vs warm book open with vm_profile_windows.py (all isolates); also FIRST_BOOK_OFFSET=1 to rule out "בראשית is bigger"
heartbeat: 2026-12-30T04:45:16Z
done so far:
- weak find-ref cold ~1027 vs warm ~720 (different queries) ~300ms borderline; FIRST_BOOK_OFFSET=1 (cold = שמות) still 928 vs 348: gap is "first open", not the book
- CPU samples (normal): main isolate only ~100-130ms busy in the ~500ms cold window -> the wait is off the UI isolate. getCpuSamples on "book search worker" kills the VM service (skip it)
next: weak run with RecentBookOpens phase durations printed (temporary lib change, not committed) -> which phase (content/toc/bookInfo/...) carries the first-open gap
heartbeat: 2026-12-30T05:02:43Z
done so far:
- weak phases (RecentBookOpens, 5 launches): first open bloc load ~400ms (content ~200, toc ~80, anchorLines ~130) vs later ~125ms (content ~25, toc ~14, anchorLines ~60). Rest of the ~500ms gap is outside the bloc.
next: /tmp/w/phase2.sh: FIRSTT prints in DbReadWorker._spawn / request (temporary) -> is the first content wait the lazy worker spawn?
heartbeat: 2026-12-30T05:14:05Z
done so far:
- FIRSTT (weak): first book open spawns db_read_worker lazily = 101ms, first textRange 184ms vs 33-47ms later. Worker is lazy by design (22101761a palmoni5 "isolate עצל אחד").
- candidate: DbReadWorker.warmUp() (spawn only) in main.dart _runDeferredCacheWarmups (after reveal), like the WebView2 prewarm
next: /tmp/w/ab.sh = weak 5 launches B (warm-up) then A (dev), same instrumentation -> /tmp/w/ap/ab_{A,B}.tsv; need >=20% of the cold open
heartbeat: 2026-12-30T05:21:55Z
done: prbody/perf30-first2-fix 971971c (NOT READY / SCOUT DONE, no code; wip d43ed8d)
