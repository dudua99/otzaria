# lib16b-seforim — progress log (6805v2 + 6604g + 7240 + 7556 option A; full build + delta)

Resume of prbody/lib16-seforim (died 08:38Z on a usage limit; no build output survived). 7402 dropped (see lib16-seforim 7402/FINDINGS.md).

- 2026-12-16 12:35Z: latest SeforimLibrary release still **v43-20261212161059** (tag → beabce5f, `git ls-remote`). build_provenance.json read.
- 12:36–12:42Z: inputs downloaded from the release pages (`build/dl.sh`), sha256 all match provenance: Sefaria `2026-12-11_03-13-48688316753-1`
  (release_metadata ac034857…11ea, archive c52682b9…4e11); otzaria-library `library-links-48692331114-1-640ae774b3d8` otzaria_latest.zip f8095103…92ff (3980 files);
  ForDB fordb-sha256-50e77d9b…3524; acronymizer 20261208 1175de57…f894; allocator seed v42 buildstate.zst e0d7e1ce…d01a; library_stats.json f47a2ecd….
- Env: JDK Oracle 25.0.1, 4 vCPU / 15 GB + 16 GB swap, `build/local_workarounds.diff` (Android plugin removed, androidx @Stable stub, Maven Central mirror) — identical for v1 and v2.
- 12:43Z: **v1 started** = SeforimLibrary beabce5f (source_commit) + SeforimMagicIndexer a5a0245b + workarounds, allocator seeded with the release's own seed (v42 buildstate), `generateSeforimDb` (full).
