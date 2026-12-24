claim: qa-p24-sql
worker: 99-U8
started: 2026-12-24T05:39:16Z
instructions: WORKER.md + QA.md + notes/round24.md + notes/p24-sql.md
next: read prbody/p24-sql-fix, verify count test on dev/branch, measure
heartbeat: 2026-12-24T05:48:40Z
findings: fresh v44 release DB has NO idx_link_type -> dev already fast (210 books 428ms dev vs 419ms branch, identical). Win only on DBs that got idx_link_type from app versions before 6947a8166 (2026-06-01, writable open ran create scripts) and kept it through SQL delta patches (stat1 snapshot without idx_link_type row, stat4 deleted). Simulated (/tmp/db/olduser.db = v44 + idx_link_type - stat4): dev 62,734ms vs branch 416ms, rows identical. BODY must state this scope.
next: test fail/pass, suites branch vs base, rewrite BODY, prbody/p24-sql-qa
done: prbody/p24-sql-qa 8dcf0a01a branch d391e026b 2026-12-24T05:51:49Z
