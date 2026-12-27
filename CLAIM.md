claim qa-btn-tools2b
time: 2026-12-27T06:23:06Z
worker: 00-B
instructions: QA.md + QUEUE row 'btn-tools2b qa' + notes/round24.md + notes/btn.md
what: independent QA of prbody/btn-tools2b-fix (perf/aramaic-browse-once-btn-tools2b @ 5ac0f1f72)
wip: wip/qa-btn-tools2b (not yet)
next: setup flutter, read fix
heartbeat: 2026-12-27T06:31:24Z
done so far:
- flutter 3.50.1 in ~/sdk; needs apt libgtk-3-dev for native assets (rustup 1.99.0 present)
- new test FAILS on base (compile: getAramaicBrowseEntries missing)
- equality reasoning: aramaicPlain == normalized key; group order peshita first identical
next: related tests branch/base (20 files importing touched files), own cost harness: browse list now built for EVERY user at first text selection (prefetch ensureAramaicLoaded) and kept in memory
done: prbody/btn-tools2b-qa 7f63272 (NOT READY: browse list built for every user at first text selection, ~200KB kept + 10-17 ms isolate; equality OK) 2026-12-27T06:43:19Z
