claim: fix-load-engine
worker: 00-A
time: 2026-12-27T10:02:03Z
will: load-engine perf per notes/load27.md (new search engine at launch/rest/search tab open; LOADS.tsv; best 1-2 fixes)
instructions: WORKER.md + FIX.md + notes/load27.md + notes/round24.md
wip: wip/fix-load-engine (none yet)
next: read notes, build ledger

heartbeat: 10:35Z
done so far:
- worktree on upstream/dev e34af2750, flutter 3.50.1, v44 in ~/.cache/otzaria-real-library (fetch.sh from perf/action-probe-btn)
- flutter test needs: apt libgtk-3-dev (super_native_extensions rust build) + rustup 1.99.0
- dev baseline: library_index_life_test +41 -2 on this machine
next: probe test (flutter test, real v44 read-only, empty index) for SeforimBackend open phases + hasUnindexedBooks at launch
