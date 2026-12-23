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
progress 2026-12-23T09:39:33Z:
wip: wip/fix-lib7989b 2d4ec31 (narrowed patch + harness scripts)
- REAL step harness (buildDibburMatchedAnchors on small unsplit DB from v44, harness/mkdb.py + HarnessDump.kt): base reproduces release (32149 vs 32148 anchors, 0 position diffs)
- result old->new: יכין +49 / -2 / 0 moved; ביאור הלכה 0; מנחת חינוך 0. All 49 added + 2 removed read by hand: correct.
- narrowed truncatedMatches (word.length > letters.length, טמאי' != טמאה); same real result; OrderTest 4/4, base 2 fail.
- running: per-module allTests (/tmp/w/runall.sh, results /tmp/w/mods.txt)
next: python CI suites, then BODY/VERDICT -> prbody/lib7989b-fix
heartbeat: 2026-12-23T09:48:35Z (loop)
heartbeat: 2026-12-23T10:03:38Z (loop)
done: prbody/lib7989b-fix 33e2c865434360988c5a97b8d1276ba8af3bfca5 (2026-12-23T10:11:48Z)
