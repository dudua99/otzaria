claim: fix-lib8166d
time: 2026-12-27T08:05Z
worker: 00-W3
what: library lib8166d (QUEUE line 4)
instructions: FIX.md + QUEUE line 4 + prbody/lib8166c-qa + prbody/lib8166c-fix patches
wip: wip/fix-lib8166d 810d02b
done so far:
- harness rebuilt, 5,682 / 5,574 reproduced; rule A (range header anywhere) +86 links
- sample 1 (q/s1.*): with Ramban/Abarbanel/Or HaChaim/Malbim/Kli Yakar exempt, 12/200 real homes; >2% books: Ibn Ezra 3/37, Radak 3/17, Rashbam 2/11, Sforno 2/10, Nachal Eshkol 1/2, Ezra ben Solomon 1/1 (+ Ibn Ezra HaKatzar 1/1 in QA sample); Rashi 0/54, Gur Aryeh 0/50, Haamek Davar 0/9
- finding: exempting Ibn Ezra keeps the issue example (Ibn Ezra Exodus 16:31) as commentary
- sample 2: 8/200 H (Rashi 5/87, Da'at Zekenim 1/18, Haamek Davar 1/14, Ohr Chadash 1/1); sample 3 on final gate (Gur Aryeh + small, 651 links): 1/200 H (Kitzur BhT, then exempted)
- patch 0004 on SeforimLibrary da24a645 (+0001-0003): TANAKH_ESSAY_COMMENTATORS (17) + range heading anywhere; tests added
next(old): exempt those too, fresh sample 2 of 200 from the remaining set; then Kotlin patch 0004 + tests, jvmTest
next: jvmTest (/tmp/w/run1.sh, then full :sefariasqlite:jvmTest base libb-base + branch via h/gt.sh), harness kotlin-out -> regate with exemptions, BODY/VERDICT
heartbeat: 2026-12-27T08:06:33Z

done: prbody/lib8166d-fix 8213186 (NOT READY, COORDINATOR DECISION: quality bar leaves gate ~ Gur Aryeh only; report example Ibn Ezra Exodus 16:31 not fixed)
