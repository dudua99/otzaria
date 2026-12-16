claim: lib-lib7399b
heartbeat: 2026-12-16T15:28:32Z
instructions: cloud-notes LIB_BUILD.md (RESUMABLE, PRIVATE REPOS) + LIB_BUILD_RESUME2.md workarounds + notes/lib7399b.md
inputs: v43-20261212161059 build_provenance (SeforimLibrary beabce5f, SeforimMagicIndexer a5a0245b, sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb 50e77d9b, acronymizer 20261208); v2 = v1 tree + book file from dudua99/otzaria-library@19800ed7 (sha256 47231fc0) + files_manifest.json hash
pipeline: prbody/lib7399-delta stageB/pipeline.sh (all|v1|v2|patch); log /home/user/work/pipeline.log; run: nohup setsid bash pipeline.sh all > pipeline.log 2>&1 &
done so far:
- 15:27Z fresh container: JDK Oracle 25.0.5.1, SeforimLibrary beabce5f + local workarounds (6805 diff minus the args hunk), fixed book fetched (47231fc0 ✔); downloading inputs
next: finish downloads, build v2 tree, start pipeline (v1 first)
