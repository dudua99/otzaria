claim: qa-7783e — worker 99-U9
2026-12-22T16:53:13Z claimed: QA of ENGINE patches prbody/7783e-fix (0001-0005, base otzaria_search_engine e5b040a) per QA.md + notes/7783e.md + QUEUE line
instructions: WORKER.md + QA.md + QUEUE line 7783e qa + notes/7783e.md
wip: wip/qa-7783e (none yet)
next: read prbody/7783e-fix + notes/7783e.md, clone engine, apply patches
2026-12-22T16:54:05Z heartbeat: patches 0001-0005 apply on e5b040a (/tmp/eng/se branch qa7783e @ 6805377). running: /tmp/eng/run_tests.sh (fmt, cargo test default+mock all-targets, clippy) -> /tmp/eng/tests.log. review concern: compaction_step holds the mutex + FRB read lock for the whole merge; &mut calls during a step WAIT (then fail) and under a fair RwLock queue searches behind them. next: verify FRB lock fairness, extra tests (error inside step, dispose, bulk, two engines), FRB regen diff
2026-12-22T16:56:14Z heartbeat (manual): FRB lock = tokio RwLock (fair): a &mut call during a step waits for the step and queues later searches -> BODY correction needed (app: setEconomyIndexing/disableSemantic/setMagicDictionaryPath can be &mut during a step). extra QA tests in worktree /tmp/eng/se2 (qa_* : error inside step, deletes before begin, bulk+bg merges, two engines). full suite still running /tmp/eng/run_tests.sh.
