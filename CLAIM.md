claim: 2027-01-01T09:12:55Z worker 00-B
item: indexrace0101 bug — index run during library update ends in error instead of stop
instructions: notes/jan01.md section indexrace0101 + prbody/flaky0101-fix BODY.md + FIX.md
wip: wip/fix-indexrace0101 (none yet)
next: read flaky0101 BODY, find the IndexingError path, show what the user sees
heartbeat: 2027-01-01T09:17:25Z
done so far:
- race path: _runIndexing passes _blockIndexingOnOpenFailure (DB not held yet), then _buildLibraryIndex -> SeforimBackend._openNow throws StateError 'held for an external write' -> bloc IndexingError; changedBooks of the run are NOT remembered (the pre-check path remembers them)
next: failing test in test/search/seforim/library_index_life_test.dart (repo subclass closes DB in prepareIndexingResources), then repair in _runIndexing
heartbeat: 2027-01-01T09:23:20Z
- wip/fix-indexrace0101 @ 9d11a006f: test bc8175b6b (fails on dev with the exact flaky0101 error) + fix (HeldForExternalWrite -> _runIndexing remembers books, returns cancelled)
next: related tests (test/ files importing indexing_repository/seforim_backend, list via git grep) branch vs base ../base; logs /tmp/rel-branch.log /tmp/rel-base.log
done: prbody/indexrace0101-fix fedca979b (branch fix/index-run-during-library-update @ 9d11a006f) 2027-01-01T09:29:40Z
