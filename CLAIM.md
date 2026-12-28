claim: 2026-12-28T08:08:57Z
worker: 00-C
item: 8379 bug (find-ref BBM + daf in Rosh), following FIX.md + notes/new28.md section 8379
instructions: FIX.md + notes/new28.md section 8379
done so far:
- reproduced on v44 (release v44-20261218123905, seforim-schema7.db.zst.part-000/001) with the findref-verify harness (wip/fix-findref-verify:fv_harness_test.dart, FV_DB/FV_Q/FV_OUT env): "ראש בבא מציעא דף כה" -> 0, "ראש בבא מציעא כה" -> book 2044, "ראש בבמ"/"רא\"ש בב\"מ" -> 0, "בבמ דף כה" -> Gemara ok
- env: apt libgtk-3-dev needed for super_native_extensions rust build in flutter test
next: find why "דף" kills the Rosh book hit (find_ref_repository.dart ~2460/4583/4610), failing test, fix
