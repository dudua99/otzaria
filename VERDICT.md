NOT READY
COORDINATOR DECISION: the data changed, the code did not; a 5-line app fix is ready on wip/fix-laaz-empty @ 0b4177105 (on upstream/dev 5d32e38bf). Open a PR / QA row only if you agree.
Facts (laaz-empty scout, 27.12):
- It worked: library v16 (v16-20260723080937, current when e803ea91a was written): the laaz book (id 5813) had 3,845 COMMENTARY links, all to 'רש"י על X'. Issue #1627 (29.9, app 0.9.97) shows the block on screen.
- It broke with library v32 (v32-20261010190601). Cause: SeforimLibrary 5a1ba0dd (ypl, 8.10, cherry-pick of ef1751095, "Fixes kdroidFilter/Zayit#503"): a link between a Sefaria `Reference` work and a non-reference book is stored as REFERENCE, so the dictionary stops being Rashi's base. First tag with it: v32; last without: v31.
- v44: 0 COMMENTARY; LINKER 3,875, REFERENCE 4,781 (3,788 of them to 'רש"י על X'), OTHER 290, QUOTATION 1. Sampled REFERENCE rows: the Rashi line holds the laaz word (4/4, e.g. ברכות 'לולבי גפנים – וידלי"ש בלע"ז' -> entry 67 wedilies).
- App code: since e803ea91a (23.7) _loadLaazLinksInternal keeps only LinkTypes.isDependentTextLink. Never changed. So the block has been empty for every user since v32 (~2.5 months).
- Issues: none open about the empty block (search לעז/לעזי/laaz, issues + PRs). Related closed: #617, #692, #884, #885, #1627/#2733. Open #8314 (load-tools) does not touch the filter.
- Library fix is NOT the right place: 5a1ba0dd is a deliberate fix (Rashi's sources panel and #692-style wrong base).
Smallest fix (app): accept REFERENCE besides the dependent types in that one loop. LINKER/OTHER/QUOTATION still ignored. Display stays guarded by isRashiTitle.
Verification:
- laaz_rashi_line_lookup_test: the new REFERENCE test fails on dev, passes on the branch; LINKER/OTHER/QUOTATION ignored (3 tests). The old test "ignores REFERENCE" was replaced (it asserted the behaviour that now hides everything).
- Real v44 through the public API (laaz_v44_probe_test.dart here): dev 0 Rashi lines with laaz; branch 1,620 lines / 1,719 entries in 12 Rashi books (שבת 388, חולין 237, יחזקאל 194 ...), e.g. רש"י על שבת #42 מורסא = קויטור"א.
- All 7 test files that mention laaz: 138 passed. dart analyze/format clean.
Not done: real-app pictures (no visual change in code; the block itself is the existing widget). Library v16-v31 still work with the branch (COMMENTARY still accepted).
