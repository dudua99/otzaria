claim: qa-7955u
time: 2026-12-24T00:45:44Z
worker: 99-U10
instructions: WORKER.md + QA.md + notes/7955u.md
plan: independent QA of prbody/7955t-fix
progress 2026-12-24T00:48:56Z: env ready (flutter 3.50.1, v44 DB sha ok). harness = copy of find_ref_toc_batch_real_db_benchmark_test with QA_QUERIES/QA_OUT. next: build own random sample, run branch vs dev 4badfe05e vs dev cb4bcf7d7; check cap suspicion (find_ref_repository ~1648).
progress 2026-12-24T00:55:57Z: own sample 228 queries (180 numeric, 50 plain): branch vs base 4badfe05e lost 0, changed 30 (1 row each). next: dev+8068+8106 (m0) vs +branch (m1), then cap test, ambiguity check
