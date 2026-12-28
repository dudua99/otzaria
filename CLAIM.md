claim: 2026-12-28T16:36:36Z worker 00-D
item: qa-re8299 (independent QA of prbody/re8299-fix by 00-W1, branch wip/re-8299 @ 924d221ca)
instructions: QA.md + notes/new28.md (After the merge of #8306, re8299)
wip: none yet
next: read QA.md + notes, check branch, run tests, real behaviour
heartbeat: 2026-12-28T16:44:14Z
done so far:
- fail-on-base: new #8277 test fails on dev 6e2933a3e (1 fail, 11 pass), wip/re-8299 924d221ca checked out
- env: flutter 3.50.1 /root/flutter, apt libgtk-3-dev needed
running: flutter test test/library test/data/repository on branch (/home/user/otzaria) and base (/home/user/base)
next: own edge-case tests (helper on real v44 shelf titles), merge-tree, prbody/re8299-qa
done: prbody/re8299-qa 80a8ab4e4a86c1682f8a8e7d003449c57a93e939 (2026-12-28T16:58:11Z) READY
