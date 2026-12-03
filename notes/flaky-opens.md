# flaky-opens — app_report_collector_test fails intermittently on CI: durationMs 1 instead of 0

Seen on CI of PR #6678 (Test shard 3/5, failed also after the in-job retry):
`test/app_report/app_report_collector_test.dart :: אבחון: ניסיונות פתיחת הספרים האחרונים, רק בהפעלה הנוכחית`
Expected `'durationMs': 0`, Actual `'durationMs': 1`.

Cause (verify): commit 8c164f27f (ypl, 3.12, "דוחות: מדוד משך פתיחת ספר בשעון מונוטוני") made RecentBookOpens measure the open duration with a real `Stopwatch` unless `monotonicElapsed` is injected (lib/app_report/services/recent_book_opens.dart ~line 62). The collector test builds `RecentBookOpens(stallThreshold: null, now: () => now)` without `monotonicElapsed`, so start→finish takes a real 0–1 ms and the exact-map expectation flakes. recent_book_opens_test.dart was updated in that commit; app_report_collector_test.dart was not.

Task: root fix in the TEST (the production code is right): inject a fixed monotonic clock in that test (e.g. `monotonicElapsed: () => Duration.zero`), and check every other test on dev that constructs RecentBookOpens / asserts durationMs or phase ms with a real stopwatch (grep test/ for RecentBookOpens( and durationMs) — fix all of them the same way. Prove the flake: run the test in a loop (e.g. 50×) on dev and count failures, then the same after the fix (0 failures). Commits: per FIX.md (if a failing-before test is not meaningful for a test-only flake, one commit is acceptable — say so in VERDICT). Title: "בדיקות: שעון מונוטוני קבוע בבדיקות דוח פתיחת הספרים (תיקון flake מ-8c164f27f)". No production change, no new setting.
