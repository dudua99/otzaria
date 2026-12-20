READY
Otzaria/SeforimLibrary (branch otzaria) — OWNER OK NEEDED (prepared only; not pushed to any library repo/fork)

Patch: SeforimLibrary-7854.patch = one commit 972d97e7 on SeforimLibrary 3850004d (v44 source_commit), author dudua99. Suggested fork branch: fix/chumash-heading-consistency-7854.
Files: generator/sefariasqlite/.../SefariaChumashNodeTitles.kt (new), SefariaBookPayloadReader.kt (+5/-1: hook in processNode, level 1 heading only), jvmTest SefariaChumashNodeTitlesTest.kt (new, 3 tests).

Evidence (v44-20261218123905 seforim.db; Sefaria export 2026-12-17_17-12-50085246524-1):
- Level-1 TOC groups with ≥2 chumash names: 95 plain, 3 all "ספר X", 3 mixed = 3263 פרדס יוסף, 3401 דברי דוד על רש״י, 3414 לבוש האורה (all source Sefaria). (v41 note said 105 books; v44 count with this definition is 101.)
- Cause: Sefaria schema node heTitles (schemas/Divrei_David_on_Rashi.json etc.: Genesis "בראשית", Exodus "ספר שמות", Leviticus "ספר ויקרא", Numbers "במדבר", Deuteronomy "ספר דברים"); generator copies them verbatim.
- Rule applied to all 6,674 export schemas: matches exactly these 3 books.
- Real export before/after (reader run on the 3 real books, real-before.txt / real-after.txt): only 8 <h2> heading lines differ (3401: 3, 3414: 3, 3263: 2); line counts identical (3025 / 4908 / 1382); heRef prefixes unchanged.
- Expected DB delta (not built — full v1/v2 build+producePatchAndVerify NOT run in this job): the 8 heading lines (v44 line ids 2079318, 2081124, 2215312, 2216222, 2216951, 2232050, 2232339, 2232676; their line_content, possibly new line ids since ids follow content hash) and the 8 tocEntry rows (322103, 322847, 374449, 374822, 375161, 380514, 380664, 380842) textId 3322/3323/3325 → existing tocText 70/81/101. Nothing else expected. A full build+delta per LIB_BUILD.md is recommended before the PR.

Tests: SefariaChumashNodeTitlesTest 3/3 pass; without the hook onlyTopLevelHeadingsChangeAndRefsKeepSefariaNames fails (1/3). Full :sefariasqlite:jvmTest: 174 suites, 1322 tests, 0 failures, 0 errors.
Build note: dl.google.com is blocked here, so for running the tests only, the Android plugin/targets and the compose-runtime compileOnly were removed locally from build.gradle.kts/core/dao (a local androidx.compose.runtime.Stable stub); these local changes are NOT in the patch. JDK Temurin 25.0.1.

Open (in BODY "להחלטת המתחזקים"): also rename line heRefs ("…, ספר שמות, …")? Not done, to stay aligned with Sefaria refs/links. Possibly report the node names upstream to Sefaria.
