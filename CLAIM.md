claim: fix-8379a
time: 2026-12-28T09:54:36Z
worker: 00-W3
will do: 8379a library per FIX.md + QUEUE line + prbody/8379-qa BODY.md
progress 2026-12-28T09:55:42Z:
instructions: QUEUE line 8379a + prbody/8379-qa BODY.md (להחלטת המתחזקים) + FIX.md; procedure like prbody/lib8187-fix (wip/fix-lib8187 has lib8187-*.dart probe)
done so far:
- SeforimAcronymizer PRs #150 #151 both MERGED (master 08578e8)
next: add literal aliases ראש בב"מ / רא"ש בב"מ (+בבמ forms) etc for all Rosh tractates in data/acronymizer.sql via export-canonical.sh; ownership tests; v44 find-ref measurement
progress 2026-12-28T09:58:33Z:
wip: wip/fix-8379a 995c6b5
done so far:
- patch on SeforimAcronymizer master 08578e8: 2 commits (ownership tests 12 fail before; data 11 aliases on 6 Rosh books, export-canonical). validate-db vs latest release ok, ownership 96/0, literal 225/0, rules ok, unittest ok
- v44 seforim.db downloaded (parts sha match manifest) at /home/user/v44 (container only)
next: patched v44 db (insert book_acronym rows by title) + fv_harness_test.dart from wip/fix-8301 on upstream/dev 68c5cad04, queries = 8301 q1+wide + rosh queries; compare
progress 2026-12-28T10:01:07Z: running harness (fv_harness_test.dart from wip/fix-8301) on upstream/dev 68c5cad04, base=v44 vs patched=v44+11 book_acronym rows (2044/2045/2047/2046/2032/2035), queries = rosh.txt(896)+wip/fix-8379 queries+8301 q1+q8187+wide = 6320. Re-run: FV_REAL_ACR=1 FV_DB=<db> FV_Q=qall.txt FV_OUT=x.tsv FV_TOP=8 flutter test test/find_ref/fv_harness_test.dart
progress 2026-12-28T10:18:50Z: dropped 'פסקי הרא"ש בב"מ/בב"ק' (removed Rosh BM from bare 'ב"מ פרק ב'/'ב"מ כה'); final 9 aliases; re-running full compare (final.db) on dev and dev+#8385 (796630d78)
done: prbody/8379a-fix 9ef05b8 (wip/fix-8379a 9390b87) 2026-12-28T10:25:48Z
