claim: qa-re8232
time: 2026-12-26T21:31:42Z
worker: 00-W6
plan: independent QA of prbody/re8232-fix per QA.md + notes/re8232.md
instructions: QA.md + notes/re8232.md, branch fix/find-ref-numeral-location-7955-v3 @ 3d07be796
done so far:
- real v44 compare dev 29ee380c6 vs branch, 4552 queries (wip/fix-findref-verify harness, qqa.txt): 14 changed, all = one location first + dev list unchanged; checked ערך שי ח / מטה אפרים א / תשובות הגאונים ה unique in DB
- timing min of 2: total 78.9s -> 80.6s, median +0.28ms, p99 +6ms, max 6->43ms (ערך שי ח)
next: related tests branch vs base, section 8, write prbody/re8232-qa
heartbeat: 2026-12-26T21:41:05Z
done: prbody/re8232-qa c7a0f3445cd8e9b1a08560892570a9c044f9860f (2026-12-26T21:59:15Z)
