claim: 2026-12-18T11:13:30Z worker 00-B
task: QA of prbody/7771-fix (fix/drag-preview-follows-cursor-7771 @ 96a9be5ee) per QA.md -> prbody/7771-qa
instructions: QA.md + notes/7771.md (if exists) + prbody/7771-fix
wip: wip/qa-7771 (none yet)
done so far:
- claimed
next: setup flutter, read fix, reproduce on dev
- 2026-12-18T11:24:49Z fail-on-base proven (compile: API missing), 4/4 pass on branch 96a9be5ee; gtk dev libs installed (apt libgtk-3-dev) for native assets
next: perf probe huge selection, analyze/format/ui_lint, related suites branch vs base, merge-tree
- 2026-12-18T11:29:03Z pushed QA commit 5b2eec0c1 (preview: layout only first 1000 chars; 1.24M-char selection 2983ms->33ms, dev 2205ms) to branch + wip/qa-7771; analyze/format clean, ui_lint 0 new
running: /tmp/run.sh otzaria|base = flutter test -j 1 over 200 test files importing the touched importers
next: compare counts, merge-tree vs open PRs, write prbody/7771-qa
heartbeat: 2026-12-18T11:39:43Z suites still running (branch ~965 tests in); merge-tree vs 77 open PRs: no new conflicts; issue #7771 open, 0 comments, no PR
heartbeat: 2026-12-18T11:54:52Z suites running (base ~2289)
done: prbody/7771-qa 7f7fc8805d2468900c4cb050ae8f4663026ef3f8 (READY; branch fix/drag-preview-follows-cursor-7771 @ 5b2eec0c1)
