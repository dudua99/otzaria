lib8379a WIP. SeforimAcronymizer patches on master 08578e8 (git am 000*.patch): ownership test cases first (10 fail before), then data (9 aliases).
final.db for app checks = v44 seforim.db (parts sha256 = manifest) + book_acronym rows:
(2044,'רא"ש בב"מ'),(2044,'רא"ש ב"מ'),(2045,'רא"ש בב"ק'),(2045,'רא"ש ב"ק'),(2047,'רא"ש בב"ב'),(2047,'רא"ש ב"ב'),(2046,'רא"ש ע"ז'),(2032,'רא"ש ר"ה'),(2035,'רא"ש מו"ק').
Harness: fv_harness_test.dart (from wip/fix-8301) copied to test/find_ref/:
FV_REAL_ACR=1 FV_DB=<db> FV_Q=qall2.txt FV_OUT=x.tsv FV_TOP=8 flutter test test/find_ref/fv_harness_test.dart
qall2.txt = rosh.txt (896 generated Rosh+short-form queries) + wip/fix-8379 queries.txt + 8301 q1 + q8187 + wide + side.txt = 6323.
dev_* = upstream/dev 68c5cad04; fix_* = same + lib/find_ref/repository/find_ref_repository.dart from 796630d78 (PR #8385).
summary.txt = python3 cls.py qall2.txt rosh.txt base final.
Dropped from the first draft: 'פסקי הרא"ש בב"מ' made bare 'ב"מ פרק ב' (rank 6) and 'ב"מ כה' (rank 13) lose פסקי הרא"ש על בבא מציעא (measured; without it both unchanged).
