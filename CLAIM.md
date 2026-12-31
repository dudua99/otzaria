claim: fix-nav8632
time: 2026-12-31T18:14Z, heartbeat 2026-12-31T18:19:02Z
worker: 00-C
instructions: WORKER.md + FIX.md + notes/dec31.md section nav8632
wip: wip/fix-nav8632 6188a666d (branch fix/daf-leaf-step-8632 base upstream/dev 7c7efc06c)
done so far:
- _stepBy delta.sign for non-daf editions is a maintainer decision with a test (a8cab5c2e palmoni5 14.12 'in an edition without daf pages a daf step is one page')
- library v45 data: Torah pages alternate verse page / commentary-only page but the phase flips 10-16 times per book: +2 from the first verse page of Genesis lands on commentary-only 388 of 394 times -> plain +2 is wrong; 'next verse page' would be exact -> MAINTAINER DECISION
- real bug found: in book view (pairs/cover) every second 'next daf' click stays in the same spread. test 15021f2f3 fails on dev, fix 6188a666d (2 lines), talmud_daf_view_test 44/44 pass
- conflicts: PR #8510 (split) moves _stepBy -> any edit conflicts
next: test/tzurat_hadaf branch vs base (running), merge-tree, prbody/nav8632-fix NOT READY (maintainer decision + partial fix ready)
done: prbody/nav8632-fix cab14c3ef (NOT READY: MAINTAINER DECISION for scroll view; partial fix fix/daf-leaf-step-8632 @ 6188a666d) 2026-12-31T18:22:44Z
