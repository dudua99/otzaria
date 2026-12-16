# lib16-seforim — progress log (6805v2 + 6604g + 7402 + 7240, full build + delta)

- 2026-12-16 07:20Z: release resolved: latest SeforimLibrary release = **v43-20261212161059** (tag → beabce5f, checked with `git ls-remote --tags`). `build_provenance.json` read.
- 07:21–07:24Z: all inputs downloaded from the release pages, sha256 checked against provenance — all match:
  Sefaria export `2026-12-11_03-13-48688316753-1` archive c52682b9…4e11 (release_metadata ac034857…11ea); otzaria-library `library-links-48692331114-1-640ae774b3d8`
  (target 640ae774) otzaria_latest.zip f8095103…92ff; ForDB `fordb-sha256-50e77d9b…3524`; acronymizer 20261208 1175de57…f894; allocator seed v42 buildstate.zst e0d7e1ce…d01a;
  published v43 seforim-schema7.db.zst parts 6c92da2a…/4dc17b5c…; library_stats.json f47a2ecd….
- Trees: v1 = SeforimLibrary beabce5f (source_commit) + local workarounds (`build/local_workarounds.diff`); SeforimMagicIndexer a5a0245b (submodule pin). JDK 25.0.1.
- 07:24Z: **v1 Sefaria phase started** (allocator seeded with the release's own seed, v42 buildstate: 8603 books / 8,428,793 lines / 7,321,740 links).
- 07:26Z: v2 tree: `git am` 6805v2 (3 commits) + 6604g (2 commits) on beabce5f — **both applied cleanly** (no 3-way needed).
- 07:30Z: **7240** (Otzaria/SeforimAcronymizer master b81d29a = release tag 20261208): acronymizer.db is built offline from `data/acronymizer.sql` (`scripts/build-db.sh`); the head build has
  exactly the same table contents as the released asset 1175de57 (Books/Acronyms/BookAcronyms/AliasRules row hashes and schema identical). Test commit first
  (`alias_rules_cases.tsv` 2 vectors + `alias_ownership_cases.tsv` 3 cases) — fails on master (2 + 2 failures); fix commit: AliasRules 84 `phrase 'קריאת שמע' → 'קרש'`,
  literal `קר"ש`, `רמב"ם קר"ש` for book 1272 `משנה תורה, הלכות קריאת שמע` (via export-canonical.sh, +5 SQL lines). `--check` ok, ownership 53/0, validate-db.sh vs release: passed.
  Fixed acronymizer.db (sha256 cd0de822…b181) is used in v2.
- 07:33Z: **7402** root cause: Sefaria's own CSV types 316 `Tur, Choshen Mishpat N:x` ↔ `Turei Zahav on Shulchan Arukh, Choshen Mishpat N:y` rows `commentary`
  (the same siman tie it has for Tur↔SA, which 233389df already stores as RELATED). The Taz declares only SA CM (base_text_titles), so step (1) of
  `resolveDirectionalConnectionTypesForMeta` does not fire, and step (2) (dependence asymmetry: Tur has none, Taz is a Commentary) makes the Tur its base → COMMENTARY.
  Not a regression of a recent commit: step (2) is as old as the resolver (521838d6); the Sefaria rows are the trigger. In v43 the Taz YD (6) / EH (5) links of v41 are already OTHER (blank rows).
  Measured on the v43 release DB before building: the broad rule "COMMENTARY only if source ∈ book_base_text" would touch **470 pairs / 72,762 links** (Mizrachi, Gur Aryeh, Siftei Chachamim, Maharam Schiff… — legitimate, density-chained);
  "primary source, oriented only by dependence" still **324 pairs / 15,839 links** (incl. Sifra→Malbim kept on purpose by 744e1517). Chosen rule is Tur-only:
  exactly **3 pairs / 323 links**: טור→טורי זהב חו"מ 316, טור→הגהות רעק"א חו"מ 4, טור→הגהות אמרי ברוך חו"מ 3. Every other oriented Tur link (בית יוסף 18,376, פרישה, ב"ח, דרכי משה, דרישה) is untouched.
  Test commit (SefariaTurOnShulchanArukhCommentaryTest: 2/4 fail on head with (COMMENTARY, SOURCE)), fix commit; 4/4 pass, SefariaParallelCodeLinksTest + SefariaLinksImporterTest pass.
- 07:34Z: v2 tree = beabce5f + 6805v2 (3) + 6604g (2) + 7402 (2), all `git am` clean; + fixed acronymizer.db.
- Seeding note: fresh ids come from one counter per table, and 7402 adds 323 new link keys in the Sefaria phase. Seeding v2 with v1's *post-Sefaria* buildstate (stage C) would shift
  every fresh link id allocated in the rest phase by 323 → noise in the delta. So the definitive v2 is seeded with **v1's final buildstate** (= what the release pipeline does) and runs after v1.
- 07:36Z: unit tests started (fix tree t, then head tree h): `:sefariasqlite:jvmTest :otzariasqlite:jvmTest`.
- 07:55Z: tests on the fix tree (6805+6604+7402): `:sefariasqlite:jvmTest` 1274/0, `:otzariasqlite:jvmTest` 202/0 (HavroutaSandwichRunsTest 6/6, HavroutaCuratedContinuationsTest 4/4,
  SefariaTurOnShulchanArukhCommentaryTest 4/4, SefariaStrayPercentMarkersTest 5/5, SefariaVersionsImportTest 7/7). Head tree running.
- 07:58Z: rebased onto the current `otzaria` head 1ccca151 (49 commits after beabce5f): 6805, 6604, 7402 all `git am` cleanly.
- 08:05Z: **7402 reversed → NOT READY.** Content check of the 316 Taz lines: 48 % open with a lemma naming the Tur/רבינו/ב"י (1 % of the other 1,581 Taz CM lines),
  266/316 have no SA link at all — the Taz on Choshen Mishpat comments on the Tur, and Sefaria's rows are right. The head's own code comment (8e705f64) says "Turei Zahav directly explains the Tur".
  No generator change proposed (see 7402/FINDINGS.md). **v2 is built WITHOUT 7402**: v2 = beabce5f + 6805v2 + 6604g + fixed acronymizer.db (7240).
- 07:39Z: v1 Sefaria phase done (15 min, BUILD SUCCESSFUL). 07:40Z: v1 rest started.
- 07:47Z: tests on head tree beabce5f (baseline): sefariasqlite 1264/0, otzariasqlite 196/0 → the fix tree adds exactly its new tests (+10 / +6), no other change.
- 07:50–07:54Z: tests on the branches rebased onto `otzaria` 1ccca151: r6604 `:otzariasqlite:jvmTest` 286/0 (HavroutaSandwichRunsTest 6/6, HavroutaCuratedContinuationsTest 4/4,
  head's new HavroutaWordCoverageTest 7/7), r6805 `:sefariasqlite:jvmTest` 1273/0.
  Note: since the release, head added a word-coverage realignment pass to GenerateHavroutaLinks (3829eab9, 961f073c, 1021eae0); the sandwich pass runs after it, so on head the 6604 counts can differ slightly from the release-code build here.
- 07:58Z: v2 runs **after** v1 (seeded with v1's final buildstate): running both at once does not fit the per-session disk allowance (each build peaks at ~14 GB, seforim.db + seforim.db.candidate;
  ~16 GB free). (Shrinking the 16 GB swap file to make room was blocked by a safety check on removing /swapfile; not needed for the serial plan.)
- 08:28Z: v1 rest: Otzaria lines 850/2967 books, 1.2 M lines.
