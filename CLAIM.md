claim qa-8423 by worker 00-C
time: 2026-12-29T05:59:13Z
instructions: QA.md + notes/new29.md section 8423 + prbody/8423-fix
next: read VERDICT/BODY, independent check on v44
heartbeat: 2026-12-29T06:03:00Z
done so far:
- issue #8423 open, no PR. branch fix/find-ref-double-book-name-8423 @ f00c411ff; test fails on dev (+36 -9), passes on branch (+45)
- own v44 check (full findRefs, harness of 8411): 1158 queries on the 128 affected books: 842 only root removed, 16 better; control 3842 queries: 13 changed, all only root removed
- running: 200 test files branch vs base (list /root/w/q23/tests.txt = files importing seforim_repository + find_ref + migration)
next: counts, analyze/format, merge-tree, prbody/8423-qa
done: prbody/8423-qa 6fc9b4a
