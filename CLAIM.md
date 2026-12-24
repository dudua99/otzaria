claim: qa-7955u
time: 2026-12-24T00:45:44Z
worker: 99-U10
instructions: WORKER.md + QA.md + notes/7955u.md
plan: independent QA of prbody/7955t-fix
progress 2026-12-24T00:48:56Z: env ready (flutter 3.50.1, v44 DB sha ok). harness = copy of find_ref_toc_batch_real_db_benchmark_test with QA_QUERIES/QA_OUT. next: build own random sample, run branch vs dev 4badfe05e vs dev cb4bcf7d7; check cap suspicion (find_ref_repository ~1648).
progress 2026-12-24T00:55:57Z: own sample 228 queries (180 numeric, 50 plain): branch vs base 4badfe05e lost 0, changed 30 (1 row each). next: dev+8068+8106 (m0) vs +branch (m1), then cap test, ambiguity check
progress 2026-12-24T00:59:48Z: wip: wip/qa-7955u 39509d684. point 2 CONFIRMED (120 tied completions → 100 rows instead of 101), test+fix committed. merged dev+8068+8106 compare: lost 0 same 30. next: points 3,4 (ambiguity across levels, alias take(3)), suite -j1 branch/base, analyze, ui_lint
progress 2026-12-24T01:03:30Z: wip: wip/qa-7955u bf1a9a6ac. point 3: stricter rule (one entry that contains all other found entries) drops 3 accidental picks (אמרי בינה י/ח: סימן in 6 places; חדות יעקב ח), reporter's 10 stay; test+fix committed. next: rerun full 228+42 compare on new head, point 4 alias, suite -j1, analyze, ui_lint
progress 2026-12-24T01:07:56Z: running suite -j1 (files in /tmp list = test/find_ref + importers of find_ref_repository/ranking) on branch bf1a9a6ac and base 4badfe05e; rerun: flutter test -j 1 $(cat suite.txt)
done: prbody/7955u-qa 26259aede (READY; branch fix/find-ref-numeral-location-7955 @ bf1a9a6ac) 2026-12-24T01:17:33Z
