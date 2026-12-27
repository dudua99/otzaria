8301 data. Harness: copy fv_harness_test.dart to test/find_ref/, run
FV_REAL_ACR=1 FV_DB=<seforim.db> FV_Q=<queries> FV_OUT=<tsv> FV_TOP=8 flutter test test/find_ref/fv_harness_test.dart
rule.db = v44 seforim.db + book_alias_rule(collective,'ציון לנפש חיה','צלח').
seforimR.tsv / ruleR.tsv = q1.txt on dev 29ee380c6 without/with the rule.
gap.json/gapq.txt/gap_dev.tsv = series volumes missing the sibling acronym, dev results (top 20).
