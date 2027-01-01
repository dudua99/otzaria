claim: 2027-01-01T10:07:45Z worker 00-B
item: qa-speed69 — independent QA of prbody/speed69-fix (menus/popups open speed)
instructions: QA.md + notes/jan01.md speed69 (rules of speed43-45) + notes/round29.md perf29 rules
wip: wip/qa-speed69 (none yet)
next: read prbody/speed69-fix BODY/VERDICT/TABLE, fetch the branch
heartbeat: 2027-01-01T10:12:20Z
done so far:
- branch perf/menus-0101 @ 631f65297 (base upstream/dev 32216a1b2); code read: simple_text_viewer fields are read only in menuBuilder (lazy), key handler and actions; talmud pager build reads selection only in _toolbar; pages listen to the controller (tzurat_hadaf 0.13.0 selectable_page.dart ListenableBuilder)
- counting tests on dev: fail 40/40/2; on branch +38 pass
running: 138 related test files (list: grep of importers + test/tzurat_hadaf + page_shape) on branch /work/qa and base /work/dev, flutter test -j 1
next: compare counts, analyze/format/ui_lint, merge-tree vs dev + open PRs, Y-PLONI checklist, BODY/VERDICT
heartbeat: 2027-01-01T10:17:49Z
- own scenario (right-click line A, Esc, right-click line B, choose commentator -> index B; orders 1-2, 2-1, 2-2): pass on branch and dev (local test, not committed)
- ui_lint exit 0 no new; analyze/format clean; merge-tree clean vs dev 319824b27; 83 open PRs: no new conflict (8510: 1 hunk with dev, 1 with branch)
next: related test counts, BODY/VERDICT
done: prbody/speed69-qa 9f5a219 (READY, no commits pushed to perf/menus-0101)
