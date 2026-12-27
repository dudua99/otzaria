claim: fix-lib8166d
time: 2026-12-27T08:05Z
worker: 00-W3
what: library lib8166d (QUEUE line 4)
instructions: FIX.md + QUEUE line 4 + prbody/lib8166c-qa + prbody/lib8166c-fix patches
wip: wip/fix-lib8166d 73381a5
done so far:
- harness rebuilt, 5,682 / 5,574 reproduced; rule A (range header anywhere) +86 links
- sample 1 (q/s1.*): with Ramban/Abarbanel/Or HaChaim/Malbim/Kli Yakar exempt, 12/200 real homes; >2% books: Ibn Ezra 3/37, Radak 3/17, Rashbam 2/11, Sforno 2/10, Nachal Eshkol 1/2, Ezra ben Solomon 1/1 (+ Ibn Ezra HaKatzar 1/1 in QA sample); Rashi 0/54, Gur Aryeh 0/50, Haamek Davar 0/9
- finding: exempting Ibn Ezra keeps the issue example (Ibn Ezra Exodus 16:31) as commentary
next: exempt those too, fresh sample 2 of 200 from the remaining set; then Kotlin patch 0004 + tests, jvmTest
heartbeat: 2026-12-27T08:00:28Z
