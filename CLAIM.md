claim: qa-8012z
time: 2026-12-23T17:19:27Z
worker: 99-U10
instructions: QA.md + QUEUE line 8012z + notes/8012y.md + prbody/8012y-fix (+ prbody/lib8012-fix)
wip: none (QA)
note: this run took over claim/fix-8012y at 16:53Z and yielded to 99-U1 after 2 min (only a bundle name count, no code, no result)
next: read prbody/8012y-fix, callers of knownDeathYear, DB v44 parts 000/001

update 2026-12-23T17:20:49Z: fail-on-dev verified (1 failing: sorts by the main year...). running 85 related files -j 3 branch a963042a8 vs base 4ba95a19d (/tmp/w/run2.sh). DB v44 parts downloading (seforim-schema7.db.zst.part-000/001 of tag v44-20261218123905).
next: picker order ברכות / שו"ע או"ח from DB with old/new rule + #8118, prbody/8012z-qa

update 2026-12-23T17:24:42Z: DB v44 sha ok. counts per generation verified on the DB (+142 ראשונים, +393 אחרונים). picker ברכות: מאירי 15->10 (ראשונים), שלטי הגיבורים 27->1 (אחרונים); או"ח unchanged. merge-tree: no new conflicts vs 45 open PRs. suites running.
next: suite counts, prbody/8012z-qa

done: prbody/8012z-qa fac370c7fb (READY; branch a963042a82 unchanged) 2026-12-23T17:31:37Z 99-U10
