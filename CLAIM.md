claim: fix-re8253c
time: 2026-12-27T01:54:59Z
worker: 00-W2
what: queue item re8253c per notes (see QUEUE.md row)
instructions: FIX.md + notes/re8253c.md + WORKER.md
base branch: fix/page-shape-initial-links-8176-v3 @ e74bf35cb; harness wip/fix-re8253b @ 1c3ed9988
wip: wip/fix-re8253c (not yet)
done so far:
- 02:00Z env ready (Flutter 3.50.1, WPE sdk+sonames, library v41 db+index sha256 ok)
next: step A commit (skip links request without targets while page-shape opening selection unresolved), then B, C; measure profile n>=10 warm, n>=4 cold per side
