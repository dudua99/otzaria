takeover: 2026-12-16T17:23:25Z from 694c1f5ceaea1105ae9578ef11edcf831d021f1a (worker 00-B; previous heartbeat >75 min old, container gone)
claim: lib-lib7399b
heartbeat: 2026-12-16T17:23:25Z
instructions: cloud-notes LIB_BUILD.md (RESUMABLE, PRIVATE REPOS) + LIB_BUILD_RESUME2.md workarounds + notes/lib7399b.md
inputs: v43-20261212161059 build_provenance (SeforimLibrary beabce5f, SeforimMagicIndexer a5a0245b, sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb 50e77d9b, acronymizer 20261208); v2 = v1 tree + book file from dudua99/otzaria-library@19800ed7 (sha256 47231fc0) + files_manifest.json hash
pipeline: prbody/lib7399-delta stageB/pipeline.sh (all|v1|v2|patch); log /home/user/work/pipeline.log; run: nohup setsid bash pipeline.sh all > pipeline.log 2>&1 &
done so far:
- 15:27Z fresh container: JDK Oracle 25.0.5.1, SeforimLibrary beabce5f + local workarounds (6805 diff minus the args hunk), fixed book fetched (47231fc0 ✔); downloading inputs
- 15:35Z all inputs re-downloaded and sha256-verified vs v43 build_provenance (sefaria archive c52682b9 ✔, release_metadata ac034857 ✔, lineage pairing ✔, otzaria_latest.zip f8095103 ✔ 3980 files, fordb 50e77d9b ✔, acronymizer 1175de57 ✔); generator compiles; v2 tree diff = book file + files_manifest.json only; 16 GB swap
- 15:36Z pipeline.sh all started (v1 → v2 → compress → producePatchAndVerify)
- 15:58Z library patch rebased onto CURRENT Otzaria/otzaria-library main 93df5638 (2026-12-16 14:46Z, 18 commits after 9a6a73f9; book blob still 050bce4 = sha256 b92f0f1c): applies cleanly, result blob cfd759f (sha256 47231fc0), body identical (commit 1784e4b, local only; patch saved locally /home/user/work/fix7399-rebased.patch)
- 15:58Z pushed prbody/lib7399-delta 45a3334 (PROGRESS + rebased patch). post.sh (/home/user/work/post.sh) kills pipeline.sh at v2 start, waits v2, runs stageC cmpdb on uncompressed v1/v2, then pipeline.sh patch
next: 2026-12-16T17:23:25Z fresh container (00-B): redo setup (JDK, SeforimLibrary beabce5f + workarounds, inputs verified), restart pipeline.sh all
