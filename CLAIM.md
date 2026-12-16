2026-12-16T13:56:27Z worker 00-E: QA of prbody/7506dd-fix (feat/compact-library-categories-7506 @ f6af88fec) per QA.md
instructions: QA.md + notes/7506dd.md
wip: none (QA; no commits yet)
done so far:
- flutter 3.50.1, libgtk-3-dev installed (needed by super_native_extensions)
- base worktree ../base @ 161265224; repro test library_grid_keyboard_focus_test.dart FAILS on base (148.1 vs 68) as claimed
- issue #7506 open, 0 comments, no PR
next: run test/library/view + importers on branch and base (-j 1), analyze/format/ui_lint, merge-tree vs dev + open PRs