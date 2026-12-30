claim: qa-src8433
time: 2026-12-30T15:15:51Z
worker: U10
what: independent QA per QA.md of prbody/src8433-fix (fix/biography-source-fold-src8433 @ 0d9fed546)
instructions: QA.md + notes/pal30.md section src8433
next: read fix VERDICT/BODY, review, tests
heartbeat: 2026-12-30T15:23:43Z
done so far:
- flutter 3.50.1 in ~/flutter; branch tests 14/14 pass; on d34d96909 (PR head) 12 fail -> fail-on-base ok
next: own scenarios (alignment, _expanded, rebuild/scroll, copy, dark), related suite branch vs base
heartbeat: 2026-12-30T15:27:13Z
wip: wip/qa-src8433 89208c779
- found: ghost button text 13.5/11/5 px below label baseline (scale 1/1.3/2); test d1fb8a81c fails on 0d9fed546; fix 89208c779 (row baseline option)
next: related suite branch vs base, analyze/format/ui_lint, merge-tree, push to fix branch, prbody
done: prbody/src8433-qa ce1befd (fix branch head 89208c779)
