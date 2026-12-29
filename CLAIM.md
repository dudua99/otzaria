claim: 2026-12-29T05:51:09Z worker 00-W5
item: qa-8424 (QA.md + notes/new29.md 8424)
instructions: QA.md + notes/new29.md 8424; branch fix/find-ref-al-word-8424 @ 869916f22
done so far:
- repro test: 3 fail on dev 2f553ff46, 27 pass on branch
- own query set: ~/q4/gen_al.py (6715 al-queries) + 12493 from wip/fix-8385q; running harness dev vs branch (out_dev/out_qa.tsv)
next: diff + classify, test/find_ref suites both sides, analyze/format/ui_lint, merge-tree, Y-PLONI checklist, prbody/8424-qa
heartbeat: 2026-12-29T05:54:11Z
- own set 19187 queries: 566 changed (all with al), 166 were empty; class 'תוספות על X' loses real books from top8 = same as dev without al
- timing median 17.1 vs 17.0 ms
next: suites both sides, analyze, prbody
heartbeat: 2026-12-29T06:06:54Z
done: prbody/8424-qa 73aabb2 (READY; no new commits; wip/qa-8424)
