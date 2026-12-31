claim qa-split31a
start: 2026-12-31T14:37:05Z
worker: 00-D
instructions: QA.md + notes/dec31.md split31 + notes/round29.md split29 rules; fix branch refactor/split31-a @ ddc7a7977
next: read notes, set up flutter, split_check, review
progress 2026-12-31T14:38:33Z:
- split_check aa70ad07f..ddc7a7977: MISSING 0, ADDED code 0, names 17->17, OK
- all moved methods were already in extension BookAcronymRepository on dev (2303-3965): extension->extension split, no dispatch change
- no show/hide imports, no source-as-text readers
running: fork CI Flutter Tests run 52983272787 on tmp/split31a-qa (ddc7a7977); dev reference run 52972018728 (aa70ad07f)
next: flutter analyze, ui_lint, related tests migration/find_ref locally, merge-tree open PRs, app start Xvfb
running 2026-12-31T14:44:23Z: related tests (201 files importing seforim_repository/find_ref) branch then base aa70ad07f: /tmp/rel_run.sh, logs /tmp/rel_branch.log /tmp/rel_base.log
