claim: fix-re8253
time: 2026-12-26T20:46:18Z
worker: 00-W3
instructions: FIX.md + notes/re8253.md (origin/cloud-notes), notes/in/8176.md
wip: wip/fix-re8253 (none yet)
branch: fix/page-shape-initial-links-8176-v3 on upstream/dev 29ee380c6
done so far:
- flutter 3.50.1 at ~/flutter, pub get OK
- analysis: 4 problems: (1) _matchesOpeningSelection compares batch sig with active only; page shape batch sig = page targets+active -> never settles; (2) initialAnchorLinesFuture awaited before first emit (up to 3s); (3) cover blocks initial focus in page shape (no #8036 restore path, see 5f7ea61ed); (4) Tur/SA reuse tab path (openBook navigateToPositionIfReused) no wait
next: write failing tests per problem (start from old tests on fix/page-shape-initial-links-8176 f07ab884a)
heartbeat: 2026-12-26T20:50:44Z
