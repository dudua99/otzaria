claim: qa-btn-readerA3
time: 2026-12-25T11:47:55Z
worker: 00-E
instructions: WORKER.md + QA.md + notes/round24.md + notes/btn.md (QA of prbody/btn-readerA3-fix)
wip: none yet
next: read QA.md, notes, check out perf/anchor-preview-keeps-items-btn-readerA3
heartbeat: 2026-12-25T11:50:50Z
done so far:
- code review of the diff (flag reset on setState/didChangeDependencies/didUpdateWidget; reset happens in build phase after hover, so parent rebuilds in the same frame still clear); no issue found yet
next: flutter pub get (running), run new test on branch + on upstream/dev base, related tests both sides, analyze/format/ui_lint, merge-tree, own regression tests (quick sequences, settings change + hover same frame)
