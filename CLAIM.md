claim: wait0101 (worker 00-D) 2027-01-01T02:36:30Z
instructions: WORKER.md + notes/jan01.md section wait0101
plan: every WAIT-MAINT/WAIT-REPORTER/WAIT-USER row of QUEUE.md: issue state + updated_at + comment count via search API (comments API blocked: 403, add_repo impossible), dev git log for the issue number -> TABLE.tsv, BODY/VERDICT -> prbody/wait0101-fix
wip: wip/fix-wait0101
next: build list of WAIT rows
progress 2027-01-01T02:39:26Z: 143 WAIT rows parsed; state/comments/updated of all issues from search API (issues.json in /tmp/w, will push to wip); dev log cross-check done. next: PR search per open/closed issue, then TABLE.tsv + BODY/VERDICT
done: prbody/wait0101-fix 255e01f33 (2027-01-01T02:48:45Z); 133 WAIT rows: SOLVED 30, CLOSED-NOT-PLANNED 17, PR-CLOSED 4, CHECK-SOLVED 8, ACTIVITY 14, STILL WAITING 43+13, NO-ISSUE 4. Comments not readable here (403).
