claim: fix-split32b
time: 2026-12-31T16:38:32Z
worker: 00-D
what: split32b refactor per notes/dec31.md split31d+split32, notes/round29.md split29 rules
instructions: FIX.md + notes/dec31.md (split31d, split32) + notes/round29.md split29 rules
wip: wip/fix-split32b (not yet)
done so far: claimed
next: choose the three files (after split31a-e / split32a), check open PRs
progress 2026-12-31T16:44:42Z:
wip: wip/fix-split32b dfb601cd9 (base upstream/dev 7c7efc06c)
files (73 open PRs at 16:40Z, none touches these; not split31a-e/split32a): lib/library/bloc/library_bloc.dart (941), lib/text_book/view/page_shape/page_shape_settings_panel.dart (942), lib/attached_libraries/repository/attached_libraries_repository.dart (989). Skipped calendar_location.dart (960, one data table).
done so far: library_bloc search -> library_bloc_search.dart (part+private extension), split_check OK, analyze lib/library clean
next: library_bloc paths/zip handlers (lines 512-691) -> library_bloc_paths.dart; then page_shape_settings_panel cards; then attached_libraries_repository
helper: scripts in claim not saved; split via part + private extension, split_check.py from cloud-notes
progress 2026-12-31T16:55:59Z: wip/fix-split32b @ 50968ae71: 4 commits done (library_bloc -> _search + _paths parts; page_shape_settings_panel -> page_shape_commentator_picker part (+ destructive_button_contract_test lists the new file); attached_libraries_repository -> attached_libraries_file_ops part, 5 prefixed lines). split_check: MISSING 5 = prefixes only. analyze of the 3 folders clean.
next: full flutter analyze, ui_lint, related tests branch vs dev, full suite (fork CI tmp/ branch like split31e), merge-tree vs open PRs, app start under Xvfb, then prbody/split32b-fix
