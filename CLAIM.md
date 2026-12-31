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
