time: 2026-12-24T20:35:58Z
worker: 99-U7
claim: fix-btn-search5
instructions: WORKER.md + notes/btn-search5.md + notes/round24.md + prbody/btn-search3-qa
plan: engine commit(&self) so searches do not wait for the indexing commit; then priority patch; equality tests
heartbeat: 2026-12-24T20:46:03Z
wip: wip/fix-btn-search5 5037d0e (branch of otzaria_search_engine from e5b040a; push to dudua99/otzaria as an unrelated history)
done so far:
- step 1 code: WriterSlot (RwLock<Option<IndexWriter>> + held AtomicBool), commit(&self), frb_generated commit -> shared lock, RetiredSnapshots in PageCache/GroupCache, 3 tests in search_concurrency_tests.rs
- v44 DB downloading to /tmp/w/db (SeforimLibrary release v44-20261218123905)
next: run tests; then patch step 2 (prbody/btn-search3-qa PATCH files), qa_inversion base/fixed/patched
heartbeat: 2026-12-24T20:55:14Z
done so far:
- step 1 tests: 3 new tests pass; stale-cache test fails without the fix (verified); full engine suite running (/tmp/w/s1-test.log): lib 1222 passed 0 failed
- worktrees: /tmp/w/se-base (e5b040a), /tmp/w/se (step 1), /tmp/w/se-p (step 1 + btn-search3-qa patch, tantivy via rust/.cargo/config.toml [patch] path /tmp/w/tv = 08766af6 + PATCH-tantivy.diff)
- harness: tests/qa_index_equality.rs from prbody/btn-search3-qa, commit via read() lock in fixed trees; added qa_mut_calls, qa_build_searching
next: /tmp/w/bin/inv.sh (qa_inversion B/F/P x duty 0/50/100 x2, one core), qa_mut_calls, equality + kill -9
heartbeat: 2026-12-24T21:05:16Z running /tmp/w/bin/inv.sh (qa-local/inv.sh in wip) -> /tmp/w/m/inv.tsv, ~15 min
heartbeat: 2026-12-24T21:18:00Z
findings: qa_inversion one core, search issued 50 ms into a commit: base 1.5-3.7 s; step 1 14-21 ms; step1+priority 6-10 ms (commit at UI 100% = 21.6 s, nobody waits). Results in wip qa-local/m/inv.log
done so far: step 1 suite 1275 passed 0 failed; clippy/fmt clean; FRB regenerated with real codegen 2.13.0 (Dart side changes RefMut->Ref)
next: chain.sh running (load.sh, kill9.sh, eq.sh) -> /tmp/w/m/*.log; then semantic-mock suite, ordinary-user run of thread_priority tests, tantivy tests, BODY.md, prbody
heartbeat: 2026-12-24T21:20:18Z (loop)
heartbeat: 2026-12-24T21:29:14Z inv+load+mut done (wip qa-local/m after next push); running kill9.sh/eq.sh and app builds /tmp/w/appP /tmp/w/appB (perf/action-probe-btn f1509e686 + dependency_overrides path engine; Flutter 3.50.1 at /opt/f350); next: series.sh-like 1-core B/P qa3_test
heartbeat: 2026-12-24T21:35:20Z (loop)
heartbeat: 2026-12-24T21:43:16Z
done so far: kill9 (3/3 equal to last finished commit), equality 2000 books with 4.7M parallel searches (all equal), step1+2 full suite 1277/0/48, ordinary-user runs OK; clean engine commits on wip/fix-btn-search5-engine (b565f12 step 1, 1d33398 step 2 = btn-search3-qa patch unchanged); P app built
next: base app build (running), then /tmp/w/bin/series.sh 1-core B/P, semantic-mock suite running, then prbody
heartbeat: 2026-12-24T21:50:22Z (loop)
heartbeat: 2026-12-24T21:57:01Z running in-app series: /tmp/w/bin/series.sh /tmp/w/m1 -1 4 (qa-local/series.sh in wip); apps /tmp/w/appB /tmp/w/appP built; all engine checks done
heartbeat: 2026-12-24T22:05:24Z (loop)
heartbeat: 2026-12-24T22:11:47Z in-app series running (P2 done), drafts in /tmp/w/out
heartbeat: 2026-12-24T22:20:26Z (loop)
done: prbody/btn-search5-fix 43e6d84 (2026-12-24T22:34:58Z); engine commits on wip/fix-btn-search5-engine
