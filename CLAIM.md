claim: fix-re8253
time: 2026-12-26T20:46:18Z
worker: 00-W3
instructions: FIX.md + notes/re8253.md (origin/cloud-notes), notes/in/8176.md
wip: wip/fix-re8253 a6e59ba27b5b9c87ca2f06ec104b722017714d83
branch: fix/page-shape-initial-links-8176-v3 on upstream/dev 29ee380c6
done so far:
- commit1 tests 454de8e58 (fail on dev); fix WIP in wip: _resolvedTargetsSignature for page shape, non-blocking anchor query, SimpleTextViewer focus restore, cover in page_shape_screen
- flutter 3.50.1 at ~/flutter, pub get OK
- analysis: 4 problems: (1) _matchesOpeningSelection compares batch sig with active only; page shape batch sig = page targets+active -> never settles; (2) initialAnchorLinesFuture awaited before first emit (up to 3s); (3) cover blocks initial focus in page shape (no #8036 restore path, see 5f7ea61ed); (4) Tur/SA reuse tab path (openBook navigateToPositionIfReused) no wait
next: fix 6610 test "אין ציונים בשורות הפתיחה" (first state now covered until anchor query answers - intended), then full test/text_book on branch+base, lint, real shots
heartbeat: 2026-12-26T20:50:44Z
heartbeat: 2026-12-26T21:02:31Z
