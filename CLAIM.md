claim: qa-btn-notes
time: 2026-12-25T09:19:00Z
worker: 00-D
instructions: WORKER.md + QA.md + notes/btn.md section 0 + prbody/btn-notes-fix
wip: none
next: QA of perf/print-open-once-btn-notes f23867b62
heartbeat: 2026-12-25T09:21:25Z
- branch conflicted with dev after #8140 merge -> merge commit 4c0b102aa pushed (resolution: _continuousText, _printLimitsKey; identical to on8140 file)
- review: output depends only on range + print limits (banner/destination/effectiveLevel do not reach the PDF); race of first render vs protection load checked: no gap
next: tests branch vs base (pre-merge running), then merged vs dev 8e3de824c, prbody/btn-notes-qa
