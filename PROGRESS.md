# lib7556b — progress log (option ב of Otzaria/otzaria#7556, full build + delta)

- 2026-12-16 12:37Z: latest SeforimLibrary release = **v43-20261212161059** (tag → beabce5f = provenance source_commit). `build_provenance.json` read.
- 12:38Z: inputs being downloaded from the release pages (Sefaria export 2026-12-11_03-13-48688316753-1, otzaria-library library-links-48692331114-1-640ae774b3d8,
  fordb-sha256-50e77d9b…3524, acronymizer 20261208, allocator seed v42-20261206004418), sha256 checked against provenance.
- Trees: v1 = SeforimLibrary beabce5f + local workarounds (`local_workarounds.diff`, same as lib16-seforim); SeforimMagicIndexer a5a0245b. JDK Oracle 25.0.1, 16 GB swap.
  v2 = beabce5f + `git am fix-7556-general.patch` (32a61b21 test → b5322d26 fix; applied cleanly on beabce5f as c7fc80d2 → 7bc3cd97) + the same workarounds.
- Plan: v1 full build (seeded with the release's own seed, v42 buildstate) → v2 full build seeded with **v1's final** buildstate → producePatchAndVerify v1→v2 → full SQL comparison.
