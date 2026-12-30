claim: qa-ref8486c
time: 2026-12-30T03:57:00Z
worker: U1
what: independent QA per QA.md of prbody/ref8486c-fix (fix/find-ref-responsa-siman-8486 @ 097463bdf) + notes/new29d.md section ref8486c-qa
instructions: QA.md + notes/new29d.md ref8486c-qa
progress 2026-12-30T04:03:09Z: flutter 3.50.1 + v44 db ready; own set /root/qa (1890 q, seed 30121) running dev vs branch with fv_harness (FV_TOP=500)
next: cmpstrict + order compare + cap growth check
progress 2026-12-30T04:23:37Z: FOUND (1) hasExactAlias flipped by unitAlias rows -> dev order broken + 2 dev rows lost ('שות תשובה יב'); (2) 108 rows uncapped ('ראש תשובה א'). fix 234c9a751 on wip/qa-ref8486c (tests 22e5d429c). running own set + both.txt on new head
next: cmp, then push to fix/find-ref-responsa-siman-8486, related tests, prbody
progress 2026-12-30T04:39:00Z: 3rd finding: generic acronym 'שות' (7 books in v44) -> 13 bad rows on own set; fix 93aae7dab (tests 0572a8bcd). wip/qa-ref8486c @ 93aae7dab. dev results identical to author's both_dev2 (0 diffs). running own+both on 93aae7dab (/root/qa/run2.sh)
next: cmpstrict both sets, related tests branch vs dev, push branch, prbody
done: prbody/ref8486c-qa 9de63f1 (READY; branch fix/find-ref-responsa-siman-8486 @ 93aae7dab) 2026-12-30T04:55:23Z
