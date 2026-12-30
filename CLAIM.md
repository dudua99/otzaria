claim: fix-ref8486c
worker: 99-U8
time: 2026-12-30T02:54:48Z
instructions: FIX.md + notes/new29d.md section ref8486c
plan: find why 'רשב תשובה יב' loses the רשב"ן row on fix/find-ref-responsa-siman-8486 @ 6050520a9
heartbeat: 2026-12-30T03:04:47Z
wip: wip/fix-ref8486c (not yet)
done so far:
- reproduced with fv_harness (wip/fix-ref8486b-data) on v44: branch 21 rows, רשב״ן (8383) missing; dev 20 rows.
- MECHANISM: not planning/dedup. Row 8383 reaches results (TOC full match) and survives dedupe/prune; it is cut in _rankResults by the relevance cap (_baseResultCap=20 + ties). dev had exactly 20 rows (no cap). The 2 new סימן rows (8623) -> 22 rows; 14 partial rows of 5746 (הערות שוליים) rank above 8383 and tie with the boundary -> 21 kept, 8383 cut.
next: flag rows from the responsaUnitAsSiman variant ('unitAlias'), and do not count them toward the 20-row cap. failing test in test/find_ref/find_ref_toc_batch_test.dart.
heartbeat: 2026-12-30T03:21:05Z
wip: wip/fix-ref8486c 097463bdf
done so far:
- fix 1 (2b7470bb9): alias rows flagged unitAlias/isUnitAlias, not counted in the 20 cap. full run (20,444 q = author 19,764 + QA 680, dev rerun same machine): bad=0, רשב״ן back.
- fix 2 (097463bdf): same for the 100 cap (חב חלק ב תשובה יב, שות הרשבא תשובה תתקמ).
- remaining drops: global AltToc fallback rows (תשובות מהרים שאלה ה, רא"ש תשובה ה) — dev skips global AltToc once a named book matches (same as the סימן query on dev); 3 wrong rows (בן פורת, תרומת הדשן x2).
next: rerun branch on both.txt at 097463bdf, cmpstrict, related tests branch vs dev, BODY/VERDICT.
done: prbody/ref8486c-fix c459741 (branch fix/find-ref-responsa-siman-8486 @ 097463bdf) 2026-12-30T03:42:38Z
