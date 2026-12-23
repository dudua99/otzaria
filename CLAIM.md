claim fix-7976s
worker: 99-U7
started: 2026-12-23T12:27:37Z
instructions: notes/linkrep.md (stages A+B only) + FIX.md
wip: wip/7976s e2c37be5d (merge commit; its 2nd parent abfb574a = clean series: site1 = c58b8bf5..2a6f59cd (A), site2 = 71dfdf13..abfb574a (B), base Otzaria_Website master 7579b459)
done so far:
- A + B code, tests, contract, fixture docs/text-corrections/fixtures/link_problem_reports_schema2.json (5 cases, verified with python sha256)
- new tests fail on base (A: 15 node + 2 vitest; B: 9 node + 1 vitest), pass after
- mongod for int tests: conda-forge mongodb-8.0.23 -> MONGOMS_SYSTEM_BINARY=<dir>/bin/mongod REQUIRE_MONGODB_TESTS=1
next: full npm test on master vs site2, lint, build, live API run (next dev + curl), patches + BODY-site1/2.md, prbody/7976s-fix
