# lib7556b — progress log (option ב of Otzaria/otzaria#7556, full build + delta)

- 2026-12-16 12:37Z: latest SeforimLibrary release = **v43-20261212161059** (tag → beabce5f = provenance source_commit). `build_provenance.json` read.
- 12:38Z: inputs being downloaded from the release pages (Sefaria export 2026-12-11_03-13-48688316753-1, otzaria-library library-links-48692331114-1-640ae774b3d8,
  fordb-sha256-50e77d9b…3524, acronymizer 20261208, allocator seed v42-20261206004418), sha256 checked against provenance.
- Trees: v1 = SeforimLibrary beabce5f + local workarounds (`local_workarounds.diff`, same as lib16-seforim); SeforimMagicIndexer a5a0245b. JDK Oracle 25.0.1, 16 GB swap.
  v2 = beabce5f + `git am fix-7556-general.patch` (32a61b21 test → b5322d26 fix; applied cleanly on beabce5f as c7fc80d2 → 7bc3cd97) + the same workarounds.
- Plan: v1 full build (seeded with the release's own seed, v42 buildstate) → v2 full build seeded with **v1's final** buildstate → producePatchAndVerify v1→v2 → full SQL comparison.
- 12:56Z: all inputs downloaded, sha256 = provenance (Sefaria archive c52682b9…4e11 / release_metadata ac034857…11ea, otzaria_latest.zip f8095103…92ff, fordb 50e77d9b…3524,
  acronymizer 1175de57…f894, seed v42 buildstate e0d7e1ce…d01a, library_stats f47a2ecd…). v1 seeded with the release's own seed.
- 12:56Z: unit tests on the v2 tree (beabce5f + option ב), `:sefariasqlite:jvmTest`: **1265 run, 14 failed** — exactly the 10 `SefariaRadbazParagraphNumbersTest` + 4 `SefariaRadbazAnchorsTest` of #6106
  (failure messages in `analysis/RADBAZ_6106.md`). The new `paragraphSeifLeafStaysBare` passes.
- 12:56Z: **v1 Sefaria phase started** (`build/pipeline.sh`: v1 sefaria → v1 rest → v2 seeded with v1's final buildstate → v2 sefaria → v2 rest → producePatchAndVerify).
- Sefaria source check of 10 random books of the 48 (seed 7556): `analysis/sefaria_source_check_10_books.tsv`.
