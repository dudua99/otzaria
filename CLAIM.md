claim: 2026-12-31T23:13:21Z worker 00-B
will do: speed42 perf (copy, print preview, export speed) per notes/round29.md perf29 rules + notes/dec31.md speed41/speed39
instructions: FIX.md + notes/round29.md + notes/dec31.md section speed42
wip: wip/fix-speed42 (not yet)
next: setup, read older TABLE.tsv (4083f91d49)
heartbeat: 2026-12-31T23:19:47Z
done so far:
- flutter 3.50.1 + pub get; branch perf/export-3112 from upstream/dev 0cb9cc1b4; library v44 downloading
- finding F1: printing_screen._buildPrintBlocks awaits each commentary link read serially (_getCommentaryContent -> link.content -> DbReadWorker.batched 'linkContent'), so the worker's same-tick batching never happens: N worker round trips + N book resolves for N links. Plan: collect printable links first, load contents concurrently (chunks of 64), then the same loop. Output must be byte-identical.
next: real-DB bench (preview of whole book / chapter with Rashi) before/after; count test with a batching fake provider
heartbeat: 2026-12-31T23:31:58Z
- commits on wip/fix-speed42: test eb50cde46 (fails on dev: 40 rounds vs 1), change ff5a96ff8; bench + TSVs in wip speed42/ (887d06954)
- real v44: chapter1 5 commentators 380 links: normal 131->43 ms, one core 176->60; book Rashi 2127 links: one core 303->75. blocks identical (sha256) dev=branch.
- share: preview layout ~2.3 s dominates (read = ~4%); Word export: docx 20-120 ms -> read is the big share.
next: related tests branch vs base (test/printing + importers), analyze/format/ui_lint, merge-tree open PRs, prbody
done: prbody/speed42-fix 47b655722 (branch perf/export-3112 @ ff5a96ff8) 2026-12-31T23:40:56Z
