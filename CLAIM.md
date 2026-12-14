# claim ta5 (S5) — utils/, core/
start: 2026-12-14 11:50 UTC
setup: Flutter 3.50.1, upstream/dev aa2dcb38d, pub get ok
skip (open PR): test/utils/highlight_primed_cache_test.dart

## LEDGER
test/utils/copy_utils_test.dart | kept | no batch (no non-KEEP tests)
test/utils/get_title_from_path_equivalence_test.dart | kept | fuzz vs oracle, strong
test/utils/remove_teamim_nikud_perf_test.dart | kept | oracle equivalence, not timing-based
test/utils/file/disk_free_space_test.dart | kept | isNotNull on volumeId is weak but harmless
test/utils/highlight_primed_cache_test.dart | skipped(open PR)
test/utils/remove_punctuation_word_separation_test.dart | batch ta5-1 (חיזוק, 7d2479afb)
test/utils/html_link_handler_test.dart | batch ta5-2 (חיזוק, c8e0377ae)
test/utils/text/css_whitelist_test.dart | kept | isNotNull paired with exact isNull checks
test/utils/file/sfnt_metadata_reader_test.dart | kept | isNotNull is a null-guard before exact asserts
test/utils/file/ttc_face_test.dart | kept
test/utils/navigation/book_opening_policy_test.dart | kept
test/utils/copy_direct_link_test.dart | kept | isNotNull guard before exact contains/startsWith
test/utils/talmud_bavli_open_format_test.dart | kept
test/utils/file/ooxml_formats_pipeline_test.dart | kept
test/utils/remove_volwels_perf_test.dart | kept | oracle + perf guard
test/utils/replace_holy_names_perf_test.dart | kept | oracle + perf guard

## NOTES (not yet ledgered; partially scanned)
- scan of whole area for tests without expect: only 'flushPending בלי רשומות מסתיים מיד' (core/error_log_file_test.dart:178), 'unmap is idempotent' (utils/file/mapped_file_test.dart:47) — both fail on a thrown error / hang, so mutation proof for FIX-WEAK not achievable; leave as KEEP.
- same-named tests in external_action_dispatcher_test.dart (book vs pdf action) are different code paths — not duplicates.
- no expect(true,..) anywhere in utils/ core/.

- 14.12 run 2 (sonnet): setup needs `apt-get install libgtk-3-dev pkg-config` (rust build of super_native_extensions). Scan for tests without expect / weak isNotNull done over whole utils/: only html_link_handler needed fixing. Remaining ~130 files not individually read.
