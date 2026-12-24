claim: fix-r24-assets
time: 2026-12-24T06:57:02Z
worker: 99-U10
instructions: WORKER.md + QA.md + notes/r24-assets.md + notes/round24.md
next: read notes, find unused bundled assets with history proof
heartbeat: 2026-12-24T07:05:19Z
wip: wip/fix-r24-assets d59b34238
done so far:
- scan: 90 bundled files, 9.68 MB own assets; every font/logo/json/svg/splash has a user except Database.sq (0 named queries, never loaded by name since 3e2e0ab1d) and assets/semantic/meivin-round2{,-windows}-onnx/model.json (last lib use removed in 138dc9a12)
- commits: 26cda174b tests (fail on dev), 11c02fcfb remove Database.sq, d59b34238 round2 identities (move one to test fixtures)
next: flutter analyze, test dirs branch vs base, merge-tree vs open PRs, write prbody/r24-assets-fix
heartbeat: 2026-12-24T07:21:23Z
- found: semantic_staged_model_compatibility_test reads both round2 identities (replaceFirst) -> both moved to test/semantic_search/fixtures
- local final branch head 87032fbbd (squashed fixup); analyze clean, ui_lint 0 new, base suite +1882 ~4 -4 (4 root-permission failures)
next: branch suite rerun (/tmp/branch_tests2.log), push refactor/unused-assets-r24-assets, prbody
done: prbody/r24-assets-fix 707ef300b (READY, refactor/unused-assets-r24-assets 87032fbbd) 2026-12-24T07:28:10Z
