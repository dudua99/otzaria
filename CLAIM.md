claim: qa-ref8486b at 2026-12-30T01:51:29Z by worker 99-U9
what: independent QA per QA.md of prbody/ref8486b-fix (branch fix/find-ref-responsa-siman-8486 @ 6050520a9)
instructions: QA.md + notes/new29d.md sections ref8486 / ref8486b + prbody/ref8486-qa
wip: wip/qa-ref8486b (none yet)
next: read QA.md, VERDICT/BODY of ref8486b-fix and ref8486-qa
progress 2026-12-30T01:52:31Z: own query set /tmp/w/qa_q.txt (680, 9 overlap with author) + qa_sim.txt (523 סימן controls), generated from v44 (110 random responsa books seed 8486 x patterns + 44 hand queries). Running author's fv_harness_test.dart (wip/fix-ref8486b-data) on dev bcaafd11b and branch 6050520a9 (bash /tmp/w/runq.sh).
next: cmpstrict.py dev vs br; fail-on-base of ab53d1b66 tests on e059f3583; related tests branch vs dev
done: prbody/ref8486b-qa 17b6e596600eeae05d014991a853412f700d6c7c (2026-12-30T02:04:37Z) NOT READY: רשב תשובה יב loses the רשב״ן row
