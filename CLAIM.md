claim: qa-flaky29c by worker U1 at 2026-12-29T16:51:18Z
instructions: QA.md + prbody/flaky29c-fix
next: read fix
heartbeat: 2026-12-29T17:07:56Z
done so far:
- reproduced: QA_DELAY=3s sleep in UserStateDatabase._withWriteConnection (temp, not committed): dev hangs (timeout 300s) on 'a daf preview reports ...: pageShape=false'; branch e5f352325 passes all 7 preview tests
- whole file delay 2s on branch: 40 pass, 1 fails with finishReportDialog 5s timeout - same on dev (pre-existing, unrelated)
- delay 12s: branch fails 'The real report operation must finish' then tearDown flushWrites still hangs (limit: writes > ~10s)
running: stress loop of the file under CPU load (6 runs)
next: related tests test/reports branch vs dev, analyze/format, merge-tree, prbody/flaky29c-qa
done: prbody/flaky29c-qa 94e1cd47f44c1ec55cd0fa5978cc978efe8b7b80 (branch fix/flaky-link-target-report-29c @ e5f352325, no commits)
