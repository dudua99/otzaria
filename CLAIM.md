claim fix-7667 by worker 00-D at 2026-12-17T12:38:43Z
instructions: FIX.md + notes/7667.md
plan: Hebrew export file names + Hebrew date via one shared helper (feature-default); branch feat/hebrew-export-file-names-7667
wip: wip/fix-7667 (none yet)
next: setup env, write failing tests

heartbeat 2026-12-17T12:46:19Z
wip: wip/fix-7667 9191b5945 (commit 1 = tests)
done so far:
- tests: test/utils/file/hebrew_dated_file_name_test.dart (new), books_list_dialog_test, app_report_history_export_test, search_results_export_dialog_test, personal_notes_manager_loading_test
- fix written locally: lib/utils/file/hebrew_dated_file_name.dart helper; notes txt/docx, books csv, search txt, sent reports json; arb keys
next: run tests on dev (fail) and branch (pass) — needs apt libgtk-3-dev etc for super_native_extensions rust build
