claim fix-re8232
time: 2026-12-26T20:46:38Z
worker: 00-W2
instructions: FIX.md + notes/re8232.md (or notes/in/re8232.md)
heartbeat: 2026-12-26T20:47:52Z
instructions: FIX.md + notes/re8232.md
wip: wip/re8232 (not yet)
done so far:
- flutter 3.50.1 installing; branch fix/find-ref-numeral-location-7955-v3 on upstream/dev 29ee380c6
next: design worker-side uniqueness proof (structure: tocEntry parentId, altToc chapter, amud mark, source id dedupe, early exit)
heartbeat: 2026-12-26T20:56:44Z
wip: wip/re8232 7cbc8863c
done so far:
- worker-side SeforimRepository.getSoleTocLocation (TOC tree walk by parentId with early exit, AltToc incl. chapter number veto, amud mark kept unless book has no amud headings), FindRefDbIsolate 'soleTocLocation', factory wiring, withLocationFirst compares source
- test/find_ref/find_ref_numeral_tail_location_test.dart written (not run yet)
next: run the test (needed apt libgtk-3-dev for native assets), then split into test commit + fix commit, base comparison
heartbeat: 2026-12-26T21:00:26Z
branch: fix/find-ref-numeral-location-7955-v3 @ 18e2b9b30 pushed (2 commits: test, fix). wip/re8232 is stale (pre-split), use the fix branch.
- new test file 9/9 pass on branch; with dev behaviour 3 fail
running: flutter test -j 1 on related files (list /tmp/w/files.txt = test/find_ref + importers of find_ref_repository/db_isolate/factory + test/migration/seforim_repository*) on branch and on ../base (worktree upstream/dev + new test file)
next: counts, analyze, ui_lint, merge-tree vs open PRs, BODY/VERDICT
heartbeat: 2026-12-26T21:15:45Z (loop)
done: prbody/re8232-fix e800c1cf7d3bfafaadc9f8fbd1485e4b496736e3 (fix branch fix/find-ref-numeral-location-7955-v3 @ 3d07be796) 2026-12-26T21:30:02Z
