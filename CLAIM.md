claim qa-4278r by worker 99-U9 at 2026-12-24T20:21:18Z
instructions: QA.md + notes/4278r-qa.md + notes/4278r.md
task: independent QA + 1 required correction of fix/reader-scroll-pixel-snap-4278r
wip: wip/qa-4278r (not yet)

heartbeat 2026-12-24T20:35:13Z
wip: wip/qa-4278r a744835b0
done so far:
- correction 1: wrapper is a repaint boundary; shift applied in a custom OffsetLayer at composite time (no markNeedsPaint per step). probe qa4278rqa/zz_paint_probe_test.dart: outside-viewport paints per sub-px step dev 0 / a48b5790a 48 / new 0.
- check 2: corrections without notify were stale on a48b5790a (10 blurred rows); new layer recomputes at composite -> 0. test/widgets/pixel_snapped_scroll_offset_test.dart (2 tests, both fail on a48b5790a).
- reader list package (positioned_sliver_list 0.2.5 compat) = single CustomScrollView: no two-viewport case.
running: /tmp/w/bg_setup.sh (probe env setup + fetch_real_library v44 + native deps) for the scroll probe dev vs branch.
next: suites test/text_book test/widgets, analyze/format/ui_lint, scroll probe (normal+weak) ברכות + שו"ע או"ח, places (check 3), merge-tree, prbody/4278r-qa.
heartbeat: 2026-12-24T20:54:17Z (loop; probe builds/runs in /tmp/w)

progress 2026-12-24T21:04:41Z
- final commits ready (not yet on the fix branch): wip/qa-4278r-final = a48b5790a + 01871b0a9 (test) + fdc0ab8ec (fix). analyze/format/ui_lint clean; merge-tree clean with dev df2f64368 and #8046 #8144 #8160 #8199 #8205 #8203.
- probe: worktrees /tmp/w/probe (branch new) /tmp/w/probedev (1df534c09) + scenario /tmp/qa/scroll4278_test.dart (= btn-reader3 r3-local scroll, gemara+SA); /tmp/w/measure.sh (normal 3+3, weak 4+4 alternating) then /tmp/w/measure2.sh (+2 normal pairs). branch suite paused (SIGSTOP) during probe.
next: summarize probe (python3 /tmp/qa/summ.py normal|weak), real-app pixel harness on new variant (dpr 1.25, control pairs), suite counts, prbody/4278r-qa.
heartbeat: 2026-12-24T21:09:19Z (loop; probe builds/runs in /tmp/w)
heartbeat: 2026-12-24T21:24:22Z (loop; probe builds/runs in /tmp/w)
heartbeat: 2026-12-24T21:39:24Z (loop; probe builds/runs in /tmp/w)
heartbeat: 2026-12-24T21:54:27Z (loop; probe builds/runs in /tmp/w)
heartbeat: 2026-12-24T22:09:29Z (loop; probe builds/runs in /tmp/w)

done: prbody/4278r-qa 010178ce5 (2026-12-24T22:24:22Z); fix branch fix/reader-scroll-pixel-snap-4278r @ fdc0ab8ec
