claim: qa-btn-nav2
worker: 99-U8
started: 2026-12-24T19:15:28Z
instructions: QA.md + notes/btn-nav2-qa.md + notes/round24.md + notes/btn.md
plan: independent QA of perf/side-pane-reader-rebuild-btn-nav2 @ d04065d5c (weak interleaved, pixels, stale lines, selection, merge-tree, analyze/tests)
wip: wip/qa-btn-nav2 (not yet)
next: setup flutter, read prbody/btn-nav2-fix, harness

--- 2026-12-24T19:21:05Z progress
wip: wip/qa-btn-nav2 (scenario nav2qa_test.dart)
done so far:
- diff read: correct; showLeftPane is read by no reader item (only the new copyWith).
- merge-tree with perf/reader-rebuilds-btn-reader3-qa 844c5bac1: ONE conflict in buildOuterList; resolution = shouldRebuildIgnoringSelection(_withLineScopedFields(previous.state, state), state.copyWith(showLeftPane: previous.state.showLeftPane)). merge-tree vs upstream/dev 1df534c09 clean.
- worktrees: /home/user/qa (branch d04065d5c + probe 6c34de0b1), /home/user/base (321f6da86 + probe); flutter 3.50.1 in ~/sdk.
next: profile builds of both (flutter build linux --profile --target=integration_test/action_probe/nav2qa_test.dart), then weak interleaved 8x8 --warm 2, then pixels / stale / selection checks.

--- 2026-12-24T19:41:45Z heartbeat
wip: wip/qa-btn-nav2 2b65a9c (nav2qa_test.dart: actions open/close nav, drag, open/close commentary + 'pix' (raw RGBA shots to PIX_DIR); pixcmp.py, pixwhere.py, interleave.sh)
done so far: analyze + format clean on the 2 touched files. First partial pixel run (gen w0, 11 shots): 9 identical, 2 differ by 24 px = 1x24 px at x1141 y160-183, flips between sides (dev drag2 / branch drag1) = blinking caret of the toc search field, not the change.
next: full pix run both sides, then weak interleaved: /tmp/w/wip/interleave.sh 8 ~/res/weak (base=321f6da86, qa=d04065d5c)

--- 2026-12-24T19:59:10Z heartbeat
done: selection (widget test qa_selection_test.dart, select-all across 48 built lines, then pane open / width 520 / close): selection and Ctrl+C text identical before/after and identical to dev (sel-qa.txt = sel-base.txt).
running: ~/chain.sh = pix run 3 (74 shots per side: gen/ber/oc x textMaxWidth 0/700, drag, setting changed while open, split view, stale lines) then weak interleave 8x2 (~/res/weak). Tests test/text_book -j 1 on branch running (paused during weak).
next: pixcmp ~/res/pix3-base ~/res/pix3-qa; weak medians; base tests; BODY/VERDICT.

--- 2026-12-24T20:10:59Z heartbeat
done: pix run 3 = 74 shots a side: 56 identical; 17 differ by exactly 1x24 px at x1141 y160-183 (blinking caret of the toc search field: only shots with the nav pane open; dev-vs-dev run 2 vs 3 differs the same way); stale-pane-after: 14 px, 1-3 colour levels at the rounded ends of the selection-gutter pill (x1195-1202 y96/130), body and text identical -> to re-check branch-vs-branch after weak.
running: weak interleave 8x2 with QA_REOPEN=0 (book kept open between samples) since 20:10:59: ~/res/weak, script /tmp/w/wip/interleave.sh (in wip). First attempt with reopen was ~10 min/launch: aborted (~/res/weak-aborted).
next: medians (cmp), pix run 4 (branch-vs-branch for shot 72), resume paused tests (kill -CONT -26548), base tests, BODY/VERDICT.
heartbeat: 2026-12-24T20:26:14Z (loop, weak interleave running)
heartbeat: 2026-12-24T20:41:16Z (loop, weak interleave running)
heartbeat: 2026-12-24T20:56:18Z (loop, weak interleave running)
heartbeat: 2026-12-24T21:11:21Z (loop, weak interleave running)

--- 2026-12-24T21:14:12Z progress
done: weak 8+8 interleaved (res/weak in wip, weakcmp -> weak-cmp.md): no metric of ui_cpu/max_build/ui_block/reaction worse in median AND min for any action; drag ui_cpu -18% median / -30% min. Only lag_run of close commentary is higher (3.8->10.3 median) while ui_cpu -19% and rebuilds 2910/4532 -> 1441/2109 (normal --count-builds). Branch tests test/text_book: 4114 pass, 1 skip, 0 fail. merged tree with reader3: analyze clean, both branches' new tests pass. pix run 4 (branch): stale shot differs from run 3 only by the temporary line highlight tint (fdeedd vs fff8f4 in one line band, identical text pixels) and the pill ends -> timing noise.
running: base tests (test/text_book -j 1).
next: write prbody/btn-nav2-qa.

done: prbody/btn-nav2-qa 16d4e03c9 (READY; branch unchanged @ d04065d5c) 2026-12-24T21:23:29Z
