claim qa-7923
start: 2026-12-21T16:02:19Z
worker: 99-U7
instructions: QA.md + notes/7923.md + prbody/7923-fix
next: setup flutter, review branch fix/group-import-errors-7923 @ f8e49134c
heartbeat: 2026-12-21T16:13:28Z
done so far: fail-on-base 4 tests fail on dev (snack list test with literal msg + 3 sidecar), 36 pass on branch; analyze/format clean. Reviewed showError call sites: multi-line only from SettingsMessages lists + plugin bridge showError (plugin text with \n now sticky).
next: broad suite running (test/core test/settings library_reload_loading_test test/user_content_import) branch then base -j 1; then ui_lint, merge-tree vs open PRs, shots check, write prbody/7923-qa
heartbeat: 2026-12-21T16:28:13Z
branch suite done: +3198 ~12 -4 (4 = root write-permission tests app_paths x2, personal_books_import_service, orphan_library_service). merge-tree clean vs dev + 41 open PRs + 7924 branch. ui_lint 0 new.
next: base suite running (/tmp/suite.sh), then write prbody/7923-qa
done: prbody/7923-qa cab4d2822 (READY, no commits on branch) 2026-12-21T16:42:16Z
