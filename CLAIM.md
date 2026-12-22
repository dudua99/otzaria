claim: fix-4394r — worker 99-U10
2026-12-22T15:43:25Z claimed: fix 4394r per QUEUE line + FIX.md (table keys vs v44 titles) -> prbody/4394r-fix
instructions: WORKER.md + FIX.md + QUEUE line 4394r
wip: wip/fix-4394r (none yet)
next: verify v44 titles
2026-12-22T15:51:44Z heartbeat
done so far:
- v44 (v44-20261218123905) vs v43 (v43-20261212161059) seforim.db: 2 keys match no v44 title: 'חדושי הלכות נדה' (v44 'חידושי הלכות נדה על שולחן ערוך יורה דעה') and 'רבינו אפרים' (v44 'רבנו אפרים על בבא קמא'); v43 has the old spellings. All other 39 keys match in both.
- fix: add both v44 keys with the same variants; tests updated (tiers test YD list -> v44 title + new spelling test; pairs test _allCommentators + v44 title).
next: fail-on-base run, suites, analyze/format, commit on fix/marker-title-spelling-4394r (base 4dffc26bd), push, prbody/4394r-fix
2026-12-22T16:08:11Z done: prbody/4394r-fix acc7871086ee6da65f40b24e8646a5bfbbe25177 (fix/marker-title-spelling-4394r adf7ca7b0)
