claim fix-4278r by worker 99-U1 at 2026-12-24T19:14:53Z
instructions: FIX.md + notes/4278r.md
wip: wip/fix-4278r
done so far: -
next: read claim/qa-4278j qa/ pixel test, reproduce in the reader at dpr 1.0/1.25/1.5/1.75
heartbeat: 2026-12-24T19:19:47Z wip/fix-4278r f4f7374d6: test (fails on dev: lines move 0.125 phys px at dpr 1.25) + fix: lib/widgets/misc/pixel_snapped_scroll_offset.dart (RenderProxyBox around the reader's ScrollablePositionedList via _withReadingExtentEstimation; paint/hit-test/paint-transform shifted by pixels - round(pixels*dpr)/dpr, listens to the viewport offset; position stays exact). Test passes.
next: real-app reproduce (claim/qa-4278j qa/ pixel harness adapted to the reader; setup tool/perf_probe/setup_linux_probe_env.sh from perf/action-probe-btn running), test/text_book -j 1, analyze/format/ui_lint, fling frame deltas, VERDICT.
heartbeat: 2026-12-24T19:24:29Z building the real Linux app for the reader pixel test (/tmp/w/pix/run.sh <variant>; test file qa4278r_reader_pixels_test.dart will be pushed to wip); test/text_book+test/widgets br vs dev running.
heartbeat: 2026-12-24T19:42:17Z wip 44f4ff42d: real-app harness in wip qa4278r/; dev breathes every 4 steps (half lines), branch moves all at once every 8 steps but the 1-row match is not clean. next: badrows analysis, finish dev run, decide.
heartbeat: 2026-12-24T19:59:40Z clean branch fix/reader-scroll-pixel-snap-4278r @ a48b5790a (test + fix); branch suites test/text_book+test/widgets 6590 pass 0 fail; real-app: dev breathes at 1.25/1.75, branch moves together; micro control clean. Waiting for dev suite counts, then prbody.
heartbeat: 2026-12-24T20:06:04Z VERDICT/BODY drafted (READY); waiting for dev suite counts (test/text_book+test/widgets on upstream/dev, ~10 min) then push prbody/4278r-fix.
done: prbody/4278r-fix 05b2add (READY; branch fix/reader-scroll-pixel-snap-4278r @ a48b5790a; evidence wip/fix-4278r qa4278r/) 2026-12-24T20:15:00Z
