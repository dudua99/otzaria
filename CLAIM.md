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
heartbeat: 2026-12-30T07:32:16Z
- Tur 380: only acronym 'טור חו"מ' -> _matchBook rank 5 (contains, reference_books_cache.dart ~1627); 'חומת אנך' x16 = title prefix rank 1, 'תנחומא' rank 2 -> 23 rows, Tur cut. Same for או"ח but fewer competitors -> Tur #4.
- running: git bisect (first-parent) in /tmp/bis between 66297e22f7 (broken) and ef214a6049 (fixed), script /tmp/w8512/bis.sh (harness, query חו"מ, top row == שולחן ערוך, חושן משפט).
next: name the fixing commit; write NOT READY (ALREADY FIXED for שו"ע, LIBRARY/MAINTAINER for Tur).
done: prbody/hoshen8512-fix b46dd9d9cf (NOT READY, ALREADY FIXED b4f867089e PR #4218; Tur = LIBRARY alias) 2026-12-30T08:03:57Z
