claim: fix-findref-verify
time: 2026-12-26T20:46:25Z
worker: 00-W6
plan: findref-verify per notes + FIX.md
wip: wip/fix-findref-verify 864ef7344b5965a4ed991f85aaf6acc8d1f1897c
instructions: notes/findref-verify.md + FIX.md
done so far:
- v44 db: SeforimLibrary v44-20261218123905 seforim-schema7.db.zst.part-000/001 (manifest sha 13ba97ef... verified), zstd -d
- harness fv_harness_test.dart (copy into test/find_ref/, FV_DB FV_Q FV_OUT env), gen.py -> 3929 queries
- needs apt libgtk-3-dev for flutter test native assets
next: run harness on BEFORE (0d913ce4ea^1) and AFTER (upstream/dev 29ee380c6), diff, classify
heartbeat: 2026-12-26T20:56:11Z
---- 2026-12-26T21:17:09Z
done so far:
- 3929 queries BEFORE(0d913ce4ea^1) vs AFTER(29ee380c6): 141 changed, 62 first changed; results in wip/fix-findref-verify (before.tsv after.tsv diff.txt cls.tsv)
- WORSE found: "ב"ב X"/"בב X" (+ רשב"א על בבא קמא, slot freed under _maxTocLookups=50 by #8241 skip); root = initials read as prefix of other book words (בבא/בבל/עזרא)
- fix branch fix/find-ref-false-hits-8181-8215 @ 391a179d6 (test 301ac3558 fails on dev 9/11, fix 11/11); fix vs AFTER: 114 changed, 0 first changed, all other-tractate rows replaced by same-tractate rows
next: flutter test test/find_ref + importers branch vs base, analyze/format/ui_lint, merge-tree vs open PRs, write prbody/findref-verify-fix
done: prbody/findref-verify-fix 1fa7c2318fbf0247c348dd9cdc797165d28c22f0 (0.000000Tdone: prbody/findref-verify-fix 1fa7c2318fbf0247c348dd9cdc797165d28c22f0 (2026-12-26T21:30:46Z); fix branch fix/find-ref-false-hits-8181-8215 @ 391a179d6
