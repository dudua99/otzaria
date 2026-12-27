claim: fix-re8253c
time: 2026-12-27T01:54:59Z
worker: 00-W2
what: queue item re8253c per notes (see QUEUE.md row)
instructions: FIX.md + notes/re8253c.md + WORKER.md
base branch: fix/page-shape-initial-links-8176-v3 @ e74bf35cb; harness wip/fix-re8253b @ 1c3ed9988
wip: wip/fix-re8253c 1640697902 (on top of e74bf35cb)
done so far:
- 02:00Z env ready (Flutter 3.50.1, WPE sdk+sonames, library v41 db+index sha256 ok)
- A committed e0a7b4edf (+test), B committed b28230362 (+test); test files pass
- dev profile build at /tmp/w/dev (29ee380c6); harness = wip/fix-re8253b re8253b_perf_test.dart, run: bash run.sh <dir> <phase> 6
- C committed dbff7b4adc + 1640697902 (LoadingIndicator, ui_lint clean); test fix for book_sort_order_loading_test (B changes order) committed
- test/text_book on branch: 4171 pass / 1 skip / 1 fail (book_sort_order, fixed after); base suite running in /tmp/w/basewt
- measurement series script: /tmp/w/series.sh (copy in wip at finish): abc/dev x4, a/ab x2, base x1 launches, each 1 cold + 5 warm
next: run series, stats (/tmp/w/stats.py), write prbody/re8253c-fix
heartbeat: 2026-12-27T03:08:16Z (loop, series running: /tmp/w/series.sh)
- 03:22Z container restarted mid-series; round-1 results (abc/dev/a/ab n=1 launch) saved in wip/fix-re8253c re8253c_measure/results; clean branch fix/page-shape-initial-links-8176-v4 (local, 3 commits on e74bf35cb) = A, B(+test fix), C
- series3 running (abc/dev rounds 2-4, base 1). If dead: re-run re8253c_measure/series*.sh setup per FIX/SHOTS env.
next: stats, write prbody/re8253c-fix (early data: abc warm 964 vs dev unmarked 650 -> likely NOT READY)
heartbeat: 2026-12-27T03:37:48Z (loop, series3 running)
heartbeat: 2026-12-27T03:52:50Z (loop, series3 running)
heartbeat: 2026-12-27T04:07:53Z (loop, series3 running)
done: prbody/re8253c-fix 6d3a1f60c8926de4b1fa2dcf315bfe5da0e7342d (NOT READY: branch 910 warm / 1074 cold vs dev unmarked 681 / 597; branch fix/page-shape-initial-links-8176-v4 @ 9cc35b6a2)
