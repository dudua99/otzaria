claim: fix-8301
worker: 00-W5
started: 2026-12-26T23:52:11Z
what: fix 8301 per FIX.md + notes/in/8301.md
instructions: FIX.md + notes/in/8301.md (queue row 8301)
done so far:
- v44 db (seforim-schema7 parts sha256 verified vs build_provenance.json) -> book 7404 'ציון לנפש חיה על פסחים' and 7841 'ציון לנפש חיה ביצה' have NO book_acronym rows; the 10 sibling volumes each have 'צלח על <מסכת>'. acronymizer.db 20261217.90 has no Books row for them (library data, SeforimAcronymizer).
next: run harness (fv_harness_test.dart from wip/fix-findref-verify) on dev / PR 8297 / 8298 for 'צלח פסחים'; test a collective AliasRule 'ציון לנפש חיה'->'צלח' in a db copy; wide query compare.
