claim: qa-8437s
time: 2026-12-29T16:55:04Z
worker: U8 (routine 99-U8)
what: independent QA of prbody/8437s-fix, branch fix/find-ref-tractate-initials-after-al-8138e @ 0dd0e9fbc
instructions: QA.md + QUEUE line 8437s qa + prbody/8437s-fix + notes/8437r.md
heartbeat: 2026-12-29T17:02:47Z
done so far:
- v44 db (seforim-schema7 parts) + flutter 3.50.1 set up; harness wip/fix-8437r-data fv_harness_test.dart
- new query set (2583: host x extra word [non-title / library-title] x initials x daf, commentary-on-commentary, title-word-only) generated
next: run base/branch, compare foreign-tractate new rows, related tests, merge-tree; push data to wip/qa-8437s
heartbeat: 2026-12-29T17:23:13Z
- runs done: q.txt 2583 (0 new foreign rows, 15 changed), q2.txt 1445 short-initials names (10 foreign rows in 6 queries, all from pre-8437s commits: 'ש"ס ב"מ' -> תפארת מנחם על ש"ס ברכות מב via _namesTractate(title 'על שס'); 'מ"א ע"ז יח' -> מאירת עיניים חו"מ עז יח), full-name variants 3422 unchanged dev->branch
- new tests: dev 6/18 pass, 286166744 15/18, branch 18/18
next: suites test/find_ref+book_aliases running (logs /tmp/w/m/suite_*.log), then analyze/format, merge-tree, push wip/qa-8437s data, prbody
done: prbody/8437s-qa 83503ddb9 (2026-12-29T17:34:21Z); data wip/qa-8437s cf237faeb
