claim qa-8411c
UTC: 2026-12-29T12:05:08Z
worker: U10
what: independent QA of 8411b second round per notes/round29.md 8411c + QA.md
instructions: QA.md + notes/round29.md section 8411c
done so far:
- branch fix/find-ref-mishna-gemara-word-8411 @ 51c0c6984 fetched; harness = wip/fix-8411:wip-8411/fv_harness_test.dart (FV_DB/FV_Q/FV_OUT env)
- v44 DB: github.com/Otzaria/SeforimLibrary/releases/download/v44-20261218123905/seforim-schema7.db.zst.part-000/001 (cat | zstd -d)
next: download flutter 3.50.1 + v44, own alias queries (ש"ס/הש"ס/גמרא/משנה names), run harness dev vs branch, merge with #8385 #8437
heartbeat: 2026-12-29T12:07:17Z
