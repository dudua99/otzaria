claim: fix-re8253c
time: 2026-12-27T01:54:59Z
worker: 00-W2
what: queue item re8253c per notes (see QUEUE.md row)
instructions: FIX.md + notes/re8253c.md + WORKER.md
base branch: fix/page-shape-initial-links-8176-v3 @ e74bf35cb; harness wip/fix-re8253b @ 1c3ed9988
wip: wip/fix-re8253c b28230362 (on top of e74bf35cb)
done so far:
- 02:00Z env ready (Flutter 3.50.1, WPE sdk+sonames, library v41 db+index sha256 ok)
- A committed e0a7b4edf (+test), B committed b28230362 (+test); test files pass
- dev profile build at /tmp/w/dev (29ee380c6); harness = wip/fix-re8253b re8253b_perf_test.dart, run: bash run.sh <dir> <phase> 6
next: step C (columns content after first painted main-text frame), then measurement series (dev / e74bf35cb / A / A+B / A+B+C)
