claim: lib-lib7315
started: 2026-12-16T13:21Z
instructions: cloud-notes LIB_BUILD.md + LIB_BUILD_RESUME2.md (env workarounds) + notes/lib7315.md
wip: wip/lib7315 (scripts + patch, pushed to dudua99/otzaria)
build inputs (v43-20261212161059 build_provenance.json): SeforimLibrary source_commit beabce5f (+SeforimMagicIndexer a5a0245b),
  sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb-sha256-50e77d9b...3524,
  acronymizer 20261208, allocator seed v42-20261206004418 buildstate.zst (all sha256-checked by dl.sh from prbody/lib16b-seforim build/dl.sh)
plan: v1 = beabce5f; v2 = beabce5f + fix (cherry-pick of fix/declared-base-per-section-7315). Sefaria phase run once (fix is in the
  post-process synthesizeSeifimAltToc stage, after the Sefaria phase), snapshot copied, then `rest` for v1 and v2, cmpdb.py, compress, producePatchAndVerify.
  Re-run: wip/lib7315 work/pipeline.sh (resumes by done.* markers) with work/run.sh, local workarounds = prbody/lib16b-seforim build/local_workarounds.diff.
