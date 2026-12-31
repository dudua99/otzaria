claim: 2026-12-31T23:17:11Z worker 00-C
will do: qa-find8666 per QA.md
heartbeat: 2026-12-31T23:18:07Z
instructions: QA.md + prbody/find8666-fix
done so far:
- test fails on base 0cb9cc1b4 (4/9), passes on branch 787fba879 (9/9)
- defect: doc comment of _dbHitResults merged with new _isAliasSectionHeading doc (to fix)
next: own v45 alias query set dev vs branch via fv harness (wip/fix-acr8646)
heartbeat: 2026-12-31T23:19:23Z
wip: wip/qa-find8666 (queries + harness + README)
running: 35,048 v45 aliases dev vs branch (command in README of wip/qa-find8666)
own 416 queries v45: only the 9 Tur rows changed (all correct)
heartbeat: 2026-12-31T23:32:20Z
done: v45 35,048 aliases: 10 rows changed (Tur x7, בית אהרן, ירושלמי x2), saved wip/qa-find8666; own 416: 9 Tur rows; QA commit 8a8e1c18d (doc comment) local
running: flutter test -j 1 test/find_ref + importers on qa and base
done: prbody/find8666-qa 703aa89d0 (2026-12-31T23:42:14Z), branch fix/find-ref-part-only-8666 @ 8a8e1c18d
