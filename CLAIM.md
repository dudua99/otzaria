claim: qa-8038h
time: 2026-12-24T00:01:27Z
worker: 99-U9
what: independent QA of #8038 round 2 (fix/find-ref-reopen-flicker-8038 @ a05d1cec0) per QA.md + notes/8038h.md
instructions: QA.md + notes/8038h.md
wip: wip/qa-8038h (none yet)
next: read rev8125, 8038g prbody; write own tests
progress 2026-12-24T00:08:10Z:
done so far: Flutter 3.50.1 + libgtk-3-dev installed; own 11 tests (QA group, local only, kept in /tmp + will be in prbody) pass on a05d1cec0
next: run them on b212c3943 and dev 4badfe05e, then suites, analyze, merge-tree, real app
progress 2026-12-24T00:14:52Z:
done so far: own tests: 4 review points FAIL on b212c3943 (all 4) and PASS on a05d1cec0; dev behaviours (close during Loading, reopen twice, Esc, failure during refresh, no-provider reuse) same on dev and branch; flicker test fails on dev only. Observation: Enter 50ms after a personal-books refresh opens first row on branch, selected row on dev (dev also opens first after debounce) -> note only.
running: full suites both sides (/tmp/claude-0/qa/suite.sh <dir> <log>), -j 1
next: counts, analyze/format/ui_lint, merge-tree vs open PRs #7911 #8068 #8106 #8147, real Linux app per notes/linuxshots/SHOTS.md
heartbeat: 2026-12-24T00:29:55Z (loop)
done: prbody/8038h-qa 33145ac (2026-12-24T00:35:42Z)
