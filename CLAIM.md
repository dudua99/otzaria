claim: fix-hoshen8512
time: 2026-12-30T06:55:31Z
worker: 99-U9
plan: fix #8512 per FIX.md + notes/new29d.md section hoshen8512
instructions: FIX.md + notes/new29d.md hoshen8512
heartbeat: 2026-12-30T07:06:49Z
done so far:
- library v44 (SeforimLibrary v44-20261218123905) data: book_acronym has 'חו"מ' -> book 385 (שו"ע חו"מ) only; Tur 380 has only 'טור חו"מ'.
- harness fv_harness_test.dart (wip/fix-ref8486c-data), FV_RULES=1: dev bcaafd11b 'חו"מ'/'חומ'/'חו״מ' -> #1 שו"ע חו"מ; release tag 0.9.98.3+809 (flutter 3.47.7) -> 12 x חומת אנך first = reproduced on the release only.
next: bisect which dev commit fixed it; why Tur is absent for חו"מ while present for או"ח.
