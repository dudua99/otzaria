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
