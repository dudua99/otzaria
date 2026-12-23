claim: fix-lib7989b
time: 2026-12-23T09:18:20Z
worker: 99-U7
instructions: WORKER.md + notes/olib23.md lib7989b
wip: none yet
next: read notes, fetch patch
progress 2026-12-23T09:33:33Z:
- patch prbody/lib7989-fix applies clean on SeforimLibrary otzaria@81d2a2d4 (no anchors/ changes since 2d6782b3)
- gradle works locally: local retrying maven mirror (python, 127.0.0.1:8765) + init script + JDK25 (apt openjdk-25) + local-only removal of android targets in core/dao + stub androidx.compose.runtime.Stable (never committed). DibburMatcherOrderTest 3/3 via :generator-common:jvmTest
- running: ./gradlew allTests --continue (log /tmp/w/all.log)
- v44 DB downloaded (/tmp/w/db/seforim.db, split+zstd line_content)
next: harness = small unsplit DB (books 3859/382, 3886/3891, all יכין/משנה) -> buildDibburMatchedAnchors old vs new -> diff
