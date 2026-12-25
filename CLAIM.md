claim: 2026-12-25T08:25:02Z worker 00-A
will do: fix 8181 per FIX.md + notes/in/8181.md
instructions: FIX.md + notes/in/8181.md
heartbeat: 2026-12-25T08:25:39Z
findings: part1 (ב"ק /שוע ranking) already fixed on dev 5d1510840 (real v44 probe). part2 real: "יש"ש על ב"ק" / "רעק"א על ב"ק" read ב"ק as number קב; "רעק"א על בבא קמא" OK.
probe: /tmp/w/probe_test.dart copy of test/find_ref/find_ref_toc_batch_real_db_benchmark_test.dart, PROBE_Q env, OTZARIA_BENCH_DB=v44 seforim.db
next: find code path (find_ref_repository.dart alias tail / #7973), failing test, fix
heartbeat: 2026-12-25T08:31:00Z
wip: wip/fix-8181 ac3c1d971 (test a396384d9 + fix)
real v44 probe: dev vs branch diff only improvements (/tmp/w/p81dev.out vs p81b.out)
next: full test/find_ref branch vs base, analyze, conflicts, prbody
done: prbody/8181-fix cf80b8aeb (READY, branch fix/find-ref-tractate-initials-8181 @ ac3c1d971) 2026-12-25T08:44:36Z
