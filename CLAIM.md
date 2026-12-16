claim: lib-lib7399b
heartbeat: 2026-12-16T23:03:16Z
instructions: cloud-notes LIB_BUILD.md (RESUMABLE, PRIVATE REPOS) + LIB_BUILD_RESUME2.md workarounds + notes/lib7399b.md
inputs: v43-20261212161059 build_provenance (SeforimLibrary beabce5f, SeforimMagicIndexer a5a0245b, sefaria 2026-12-11_03-13-48688316753-1, otzaria library-links-48692331114-1-640ae774b3d8, fordb 50e77d9b, acronymizer 20261208); v2 = v1 tree + book file from dudua99/otzaria-library@19800ed7 (sha256 47231fc0) + files_manifest.json hash
pipeline: prbody/lib7399-delta stageB/pipeline.sh (all|v1|v2|patch); log /home/user/work/pipeline.log; run: nohup setsid bash pipeline.sh all > pipeline.log 2>&1 &
done so far:
- 15:27Z fresh container: JDK Oracle 25.0.5.1, SeforimLibrary beabce5f + local workarounds (6805 diff minus the args hunk), fixed book fetched (47231fc0 ✔); downloading inputs
- 15:35Z all inputs re-downloaded and sha256-verified vs v43 build_provenance (sefaria archive c52682b9 ✔, release_metadata ac034857 ✔, lineage pairing ✔, otzaria_latest.zip f8095103 ✔ 3980 files, fordb 50e77d9b ✔, acronymizer 1175de57 ✔); generator compiles; v2 tree diff = book file + files_manifest.json only; 16 GB swap
- 15:36Z pipeline.sh all started (v1 → v2 → compress → producePatchAndVerify)
- 15:58Z library patch rebased onto CURRENT Otzaria/otzaria-library main 93df5638 (2026-12-16 14:46Z, 18 commits after 9a6a73f9; book blob still 050bce4 = sha256 b92f0f1c): applies cleanly, result blob cfd759f (sha256 47231fc0), body identical (commit 1784e4b, local only; patch saved locally /home/user/work/fix7399-rebased.patch)
- 15:58Z pushed prbody/lib7399-delta 45a3334 (PROGRESS + rebased patch). post.sh (/home/user/work/post.sh) kills pipeline.sh at v2 start, waits v2, runs stageC cmpdb on uncompressed v1/v2, then pipeline.sh patch
- 19:14Z v1 done (219 min; books 8394/lines 8,052,626 = v43; book local id 6016), at build/seforim.db.v1; v2 started 19:14Z; pushed prbody 'v1 built'
- 22:10Z v2 done; full cmpdb: only book 6016 336 lines (+ re-keyed line_toc/link/link_range/link_coverage, contentHash) — pushed stageC/ to prbody; compress+patch running
- 22:44Z worker restart killed v2 compress mid-run (DBs quick_check ok); 22:52Z re-running pipeline.sh patch (compress validates/redoes, then producePatchAndVerify), log /home/user/work/patch.log
- 23:05Z DONE: prbody/lib7399-delta 684bd141 (VERDICT READY, DELTA, PR_BODY, rebased patch)
next: none — done: prbody/lib7399-delta 684bd141e38f50dcd972c12fc7472169decf7c7d
