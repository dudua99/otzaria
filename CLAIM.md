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
