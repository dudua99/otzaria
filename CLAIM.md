claim: fix-8045w
started: 2026-12-23T16:53:30Z
worker: 99-U7
what: notes/8045w.md — measure engine wait before indexing run in Work times
instructions: FIX.md + notes/8045w.md
wip: wip/fix-8045w (none yet)
next: locate Work times block on upstream/dev

heartbeat 2026-12-23T17:02:08Z
wip: wip/fix-8045w 78a1885fb
done so far:
- engineWait stage added (requiresManualReindex, temp-fallback check, indexedBooksReady); canary start+forget -> preparation
- 2 tests in test/indexing/repository/indexing_repository_test.dart (group 'אבחון ריצות אינדוקס', '#8045'), fail on dev (null), pass on branch
next: full test/indexing suite + flutter analyze, then prbody

done: prbody/8045w-fix 77cf8337b (branch fix/index-run-engine-wait-8045 @ 89d0a06fc) 2026-12-23T17:06:19Z
