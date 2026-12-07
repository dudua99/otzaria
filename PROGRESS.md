# 6805 stage C — progress log

- 2026-12-07 08:30Z: inputs downloaded and verified (sha256 all match ROOT.md):
  Sefaria archive 6c6a7adb…a01c (release_metadata 0d8b4158…dbfd9), otzaria_latest.zip 7aa72f6b…5289 (provenance target b51a108c),
  fordb_latest.zip a2500c01…2097, acronymizer.db (20261125.72) 8eefc174…19e3.
- Trees: v1 = SeforimLibrary adb91b28 + local_workarounds; v2 = adb91b28 + `git am fix-6805.patch` (→ a061a1a5, applied cleanly) + local_workarounds.
  SeforimMagicIndexer a5a0245b in both. JDK Oracle 25.0.5.1.
- 08:36Z: v1 Sefaria phase (`:sefariasqlite:generateSefariaSqlite`) started.
- 09:23Z: v1 Sefaria phase done (49 min). v1 seforim.db after the Sefaria phase: book `בית יוסף` = local id 562 (published v41 id 3900; local ids differ),
  **119 lines with 261 '%'** — reproduces the release. Unit tests on v2 tree: SefariaStrayPercentMarkersTest 5/5, SefariaTurSeifMarkers* 10/10 pass.
- 09:24Z: v1 rest (`generateSeforimDb -x :sefariasqlite:generateSefariaSqlite`) and v2 Sefaria phase started concurrently (16 GB swap file added).
  v2 allocator seeded with v1's `seforim.db.buildstate` as it stood after v1's Sefaria phase.
- 10:17Z: v2 Sefaria phase done (53 min, run concurrently). v2 rest started 10:18Z.
- **Sefaria-phase DB comparison v1 → v2** (every table, PK join, all columns; `stageC/sefaria_phase_changed_lines.md`):
  every table identical (row counts and contents) **except `line`: 119 rows changed, all bookId 562 (בית יוסף), 116 חושן משפט + 3 אבן העזר,
  only `content` and `charCount` (−1 per '%'), 261 '%' removed**; each new content == old content with `(?<=[\[(])%(?=[א-ת])` removed (119/119).
  line ids, line_toc, tocEntry, link*, alt_toc*, version_line unchanged. The 5 other `[%`/`(%` occurrences (שערי תורת בבל ×4 `(%)`/`[%]`, פסקי הרא"ש על מגילה `(%יהודה)`) are untouched.
- 12:36Z: **v1 full build done** (rest 192 min, BUILD SUCCESSFUL). v1 vs published v41 `library_stats.json`: books 8270 = 8270, lines 7,934,869 = 7,934,869
  (links 4,454,193 vs 7,005,434: LINKER links come from the GPU relink, not run locally — same on both sides). Final v1 DB: בית יוסף (562) 119 lines / 261 '%'.
- 13:21Z: v2 full build done (rest 182 min). 13:41Z: producePatchAndVerify ✅ verified (20 min). Full SQL comparison done.
  Result: main text exactly as expected (119 lines / 261 '%', book contentHash), **plus 119 `version_line` rows** NULL → uncleaned copy → VERDICT NOT READY (see VERDICT.md).
