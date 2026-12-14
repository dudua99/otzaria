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

## NOTES (not yet ledgered; partially scanned)
- scan of whole area for tests without expect: only 'flushPending בלי רשומות מסתיים מיד' (core/error_log_file_test.dart:178), 'unmap is idempotent' (utils/file/mapped_file_test.dart:47) — both fail on a thrown error / hang, so mutation proof for FIX-WEAK not achievable; leave as KEEP.
- same-named tests in external_action_dispatcher_test.dart (book vs pdf action) are different code paths — not duplicates.
- no expect(true,..) anywhere in utils/ core/.
