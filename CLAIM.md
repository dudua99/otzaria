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
