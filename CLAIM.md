claim: fix-8045j
time: 2026-12-23T13:21:51Z
worker: 99-U9
what: #8045 round 2: repeated indexing of the attached library; reproduce on tag 0.9.98.3+99803 and dev
instructions: FIX.md + notes/8045j.md (+ prbody/8045i-fix, wip/fix-8045i)
wip: wip/fix-8045j
next: read 8045i result, check IndexingBloc on tag and dev
---
2026-12-23T13:26:28Z progress
wip: wip/fix-8045j 5793d73c33eaf44fb96e2c2a80515d0c9a55a831
done so far:
- tag 0.9.98.3+809 (version 0.9.98+99803): IndexingBloc sequential(); queued RunIndexing recomputes the work list at run start via isBookIndexed(indexedFilePaths) -> a repeat of the same new books writes nothing; a full re-write needs check (StampChangeDetector says changed) or pending/changed keys
- dev experiment test/indexing/attached_queue_8045j_test.dart (in-memory text path, real engine): A 50 written, queued B same books -> 0, queued C check of 50 -> 0 changed
next: same experiment through the REAL attached-DB engine batch path (LibraryLineSource.ensureHostSqlite + AttachedLibraryRegistry with SeforimFixtureDb + enableEngineSources), then restart (new engine instance on same dir), then tag if feasible
---
2026-12-23T13:40:17Z progress
- MECHANISM REPRODUCED (tag + dev, real engine): RefreshLibrary during a run -> reopenIndex closes writer/disposes engine -> uncommitted writes lost, indexedFilePaths reloaded from disk -> next queued run rewrites the books
- fix branch fix/attached-library-double-index-8045 @ 39e6d275b (test 2dbb7e420 + fix: skip reopen in LibraryBloc refresh while isIndexing)
- experiments on wip/fix-8045j 3e88abe84
next: related tests branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, BODY/VERDICT
2026-12-23T14:04:30Z heartbeat: branch suite done (3796 pass/1 skip/5 fail incl 3 support files); base suite running: bash /tmp/w/env/t8045.sh (second half)
---
2026-12-23T14:26:32Z done: prbody/8045j-fix 307c27d46e796ef074fa36810839838532ad4127 (READY, Refs #8045, branch fix/attached-library-double-index-8045 @ 39e6d275b)
