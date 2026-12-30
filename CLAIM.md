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
