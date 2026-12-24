claim: qa-btn-tabs2 2026-12-24T15:15:41Z worker 99-U7
what: independent QA of perf/tab-switch-rebuilds-btn-tabs2 @940b99432 per QA.md + notes/btn-tabs2-qa.md + notes/btn.md section 0
instructions: QA.md + notes/btn-tabs2-qa.md
wip: wip/qa-btn-tabs2 (none yet)
done so far: -
next: setup flutter, read diff
heartbeat: 2026-12-24T15:23:10Z
done so far: code review of the 4 lib files (stale-state audit re-checked); flutter 3.50.1 in ~/sdk; libgtk-3-dev needed for super_native_extensions native assets
next: run new tests on branch + base (fail-on-base), related suites, probes of stale cases
heartbeat: 2026-12-24T15:35:20Z
done so far:
- new tests: branch 15/15 pass; on dev cd5783445 2 fail (the two verification tests) -> fail-on-base OK
- related 50 files (grep of imports of the 4 lib files): branch 1,102 pass (+1 load error = small_screens_fixture.dart, no main); base running
- analyze/format clean, ui_lint exit 0 baseline unchanged; merge-tree clean vs dev 321f6da86 and 21 open PRs
- own tests written (/tmp only so far): callbacks of non-rebuilt item (ctx menu close-left, middle click, click index, ctrl click, dark multi-select); pictures 20 states
next: real-app probe running (/tmp/w/pmeasure.sh: normal 5+5, weak 3+3, tabs_test.dart from prbody); then run own tests base vs branch, write prbody/btn-tabs2-qa
heartbeat: 2026-12-24T15:42:24Z (loop)
heartbeat: 2026-12-24T15:45:50Z
wip: wip/qa-btn-tabs2 (pictures sha, own tests, measure script)
done so far (add):
- related base: 1,100 pass / 2 fail (exactly the 2 verification tests) + fixture load error; branch 1,102 / 0
- 20 strip pictures dev = branch byte-identical (widget renders, sha256 in wip)
- QA commit 168c68a7e pushed to perf/tab-switch-rebuilds-btn-tabs2: +2 tests (context menu close-after, middle click, click index, Ctrl click on a NOT rebuilt item)
next: wait /tmp/w/pmeasure.sh (normal 5+5, weak 3+3), summarize with summ.py from prbody/btn-tabs2-fix, write prbody/btn-tabs2-qa
heartbeat: 2026-12-24T15:57:27Z (loop)
heartbeat: 2026-12-24T16:12:30Z (loop)
heartbeat: 2026-12-24T16:27:33Z (loop)
heartbeat: 2026-12-24T16:42:35Z (loop)
heartbeat: 2026-12-24T16:57:38Z (loop)
