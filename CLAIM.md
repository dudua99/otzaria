claim: wait0101 (worker 00-D) 2027-01-01T02:36:30Z
instructions: WORKER.md + notes/jan01.md section wait0101
plan: every WAIT-MAINT/WAIT-REPORTER/WAIT-USER row of QUEUE.md: issue state + updated_at + comment count via search API (comments API blocked: 403, add_repo impossible), dev git log for the issue number -> TABLE.tsv, BODY/VERDICT -> prbody/wait0101-fix
wip: wip/fix-wait0101
next: build list of WAIT rows
