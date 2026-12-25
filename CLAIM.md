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
heartbeat: 2026-12-25T12:00:37Z
done so far:
- new test fails on upstream/dev 8e3de824c (Expected 1 Actual 8), passes on branch 38ef186d2 (branch base == current dev)
- own tests (untracked so far): font size change same frame as open/close -> all lines rebuilt; A->B anchor switch in one frame; continuous mode: all pass; font test FAILS if the didUpdateWidget reset is removed (guard works)
next: related tests (84 files) branch vs base running, analyze/format/ui_lint, merge-tree, commit invalidation tests, prbody
heartbeat: 2026-12-25T12:02:29Z
running: bash /tmp/w/suite.sh (flutter test -j 1 on 84 files importing CombinedView, branch then base); fix commit pushed 5df2ec69a (2 invalidation tests)
heartbeat: 2026-12-25T12:17:31Z (loop)
done: prbody/btn-readerA3-qa 1aac72d (READY; branch head 5df2ec69a) 2026-12-25T12:28:16Z
