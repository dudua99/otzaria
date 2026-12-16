# lib16-seforim — progress log (6805v2 + 6604g + 7402 + 7240, full build + delta)

- 2026-12-16 07:20Z: release resolved: latest SeforimLibrary release = **v43-20261212161059** (tag → beabce5f, checked with `git ls-remote --tags`). `build_provenance.json` read.
- 07:21–07:24Z: all inputs downloaded from the release pages, sha256 checked against provenance — all match:
  Sefaria export `2026-12-11_03-13-48688316753-1` archive c52682b9…4e11 (release_metadata ac034857…11ea); otzaria-library `library-links-48692331114-1-640ae774b3d8`
  (target 640ae774) otzaria_latest.zip f8095103…92ff; ForDB `fordb-sha256-50e77d9b…3524`; acronymizer 20261208 1175de57…f894; allocator seed v42 buildstate.zst e0d7e1ce…d01a;
  published v43 seforim-schema7.db.zst parts 6c92da2a…/4dc17b5c…; library_stats.json f47a2ecd….
- Trees: v1 = SeforimLibrary beabce5f (source_commit) + local workarounds (`build/local_workarounds.diff`); SeforimMagicIndexer a5a0245b (submodule pin). JDK 25.0.1.
- 07:24Z: **v1 Sefaria phase started** (allocator seeded with the release's own seed, v42 buildstate: 8603 books / 8,428,793 lines / 7,321,740 links).
- 07:26Z: v2 tree: `git am` 6805v2 (3 commits) + 6604g (2 commits) on beabce5f — **both applied cleanly** (no 3-way needed).
