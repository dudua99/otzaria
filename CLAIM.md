claim: fix-8301
worker: 00-W5
started: 2026-12-26T23:52:11Z
what: fix 8301 per FIX.md + notes/in/8301.md
instructions: FIX.md + notes/in/8301.md (queue row 8301)
done so far:
- v44 db (seforim-schema7 parts sha256 verified vs build_provenance.json) -> book 7404 'ציון לנפש חיה על פסחים' and 7841 'ציון לנפש חיה ביצה' have NO book_acronym rows; the 10 sibling volumes each have 'צלח על <מסכת>'. acronymizer.db 20261217.90 has no Books row for them (library data, SeforimAcronymizer).
next: run harness (fv_harness_test.dart from wip/fix-findref-verify) on dev / PR 8297 / 8298 for 'צלח פסחים'; test a collective AliasRule 'ציון לנפש חיה'->'צלח' in a db copy; wide query compare.
progress 2026-12-27T00:05:54Z:
- reproduced on dev 29ee380c6 + PR 8297 + PR 8298 with full findRefs path on v44 (harness fv_harness_test.dart + FV_REAL_ACR=1 loads worker getBookAcronymCache incl. book_alias_rule): 'צלח פסחים' 0 results, 'צלח ברכות' ok.
- adding book_alias_rule collective('ציון לנפש חיה','צלח') to a db copy fixes פסחים + ביצה, no code change. => LIBRARY (SeforimAcronymizer AliasRules).
- category: 483 gap queries in 57 series, 301 fail on dev (gap.json in wip).
running: wide compare 5303 queries dev vs rule vs rule2 (/tmp/w/wide_*.tsv)
next: diff wide results, write prbody/8301-fix NOT READY LIBRARY.
done: prbody/8301-fix 010dc5aba (NOT READY LIBRARY: SeforimAcronymizer collective 'ציון לנפש חיה'->'צלח'; data wip/fix-8301 93b8f50) 2026-12-27T00:13:38Z
