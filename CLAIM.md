claim qa-7261r
time: 2026-12-21T17:59:34Z
worker: 99-U1
what: QA of prbody/7261r-fix per QA.md (branch fix/alt-arrow-landed-segment-7261 @ 29622028f)
instructions: QA.md + notes/7261r.md + prbody/7261r-fix
wip: none yet
done so far: claimed
next: read QA.md, check out fix branch, fail-on-base, suites
heartbeat: 2026-12-21T18:08:18Z
done so far: flutter 3.50.1 at ~/flutter (needs apt libgtk-3-dev for native assets); new test passes on branch 29622028f
next: fail-on-base (running), related suites test/text_book + test/tabs -j 1 branch vs base, analyze/format/ui_lint, merge-tree vs open PRs
heartbeat: 2026-12-21T18:20:09Z
done so far: fail-on-base OK (dev: visibleLines [33..42] no 31; branch passes). analyze/format clean, ui_lint 0 new. merge-tree clean vs dev and 182 recent PR heads (no PR touches line_scroll_controller.dart).
running: flutter test -j 1 test/text_book test/tabs on branch and base (~15 min)
next: extra probe (wheel scroll after landing does not keep stale _landed), then prbody/7261r-qa
heartbeat: 2026-12-21T18:38:14Z suites still running (~4100 tests done)
done: prbody/7261r-qa 0423f6dc74cb56d89bd1d9a6b0923fdc27aab75b (2026-12-21T18:43:06Z) READY
