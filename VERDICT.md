READY
FIX: Otzaria/Otzaria_Offline_update#414 — patch 0001-414.patch (base main @ 3dd8c81, one commit, author dudua99). Fixes #414.
Base: Otzaria_Offline_update main @ 3dd8c81e578d8f86d26373b10ba93d041ef13f5d. Open PRs checked (refs/pull heads 472–488, incl. #480 #486 #487 #424): none touches custom_apps_controller / custom_app_status / custom_apps_screen; the patch applies cleanly on main.

| issue | state | evidence |
|---|---|---|
| #414 "תוכנות נוספות" אומרת "אין חיבור לרשת" כשגיטהאב רק הגביל בקשות | FIX | `_checkOnline` (custom_apps_controller.dart:548 on main) had `catch (_) { onlineUnavailable.add(id) }`: every failure, including `GithubRateLimitException` (403 with retry-after), became "אין חיבור לרשת כרגע" (custom_app_status.dart:98) and the summary `checkAllOnlineAllFailed` "כנראה אין חיבור לרשת". Second gap: `downloadAllOutdated` (lines 702-707) never re-checked an app already in `onlineUnavailable`, so after one offline check "הורדת כל העדכונים" kept answering "לא נבדק" although the computer was online. |

What changed (launcher_app only, no new strings, no new setting, `onlineState` untouched):
- controller: keeps the known reason of a failed check (`knownFailureText`, failure_text.dart — already returns `GithubRateLimitException.message` with the minutes). A plain network failure (`failureNetwork`) or an unknown error keeps today's "אין חיבור לרשת כרגע". New public `onlineFailureText(id)` / `onlineFailureSummary`.
- custom_app_status: the "ברשת" row / single-check snack shows that reason.
- custom_apps_screen: "בדיקה לכולן" and "הורדת כל העדכונים" show the reason instead of "כנראה אין חיבור לרשת"; when only some failed, the reason is appended after "ל-N תוכנות הבדיקה לא הצליחה."
- `downloadAllOutdated` re-checks apps whose last check failed (a failed check is not an answer); `checked`/`notChecked` counting adjusted so an app the cancel stopped before re-checking is not counted as checked.

Tests (launcher_app/test/custom_apps_test.dart, 4 new, group "הורדה לכל התוכנות"):
1. `#414: הגבלת בקשות של גיטהאב מוצגת בדף התוכנה ובסיכום, לא "אין רשת"` — FAILS on main (snack "כנראה אין חיבור לרשת"), passes with fix.
2. `#414: כשל רשת אמיתי שומר על "אין חיבור לרשת"` — guard; passes on main and with fix.
3. `#414: הגבלה בתוכנה אחת מתווספת לסיכום של "לא נבדקו"` — FAILS on main, passes.
4. `#414: הורדה מרוכזת בודקת שוב תוכנה שהבדיקה שלה נכשלה` — FAILS on main (peeked ['a'] not ['a','a']), passes.
(On main the API lines `onlineFailureText`/`onlineFailureSummary` were removed for the "before" run so it compiles.)

Commands run (Linux, Flutter 3.47.2 = CI pin):
- launcher_app: `flutter pub get --enforce-lockfile`, `flutter analyze --no-pub --no-fatal-infos` → 1 info, pre-existing on main (test/app_session_test.dart:3755).
- `dart format --output=none --set-exit-if-changed lib test` → 0.
- `flutter test --no-pub test/custom_apps_test.dart --plain-name 414` → 4/4.
- full `flutter test --no-pub` in launcher_app → +3572 ~285 -252. The 252 failures are Linux-only ("The launcher can install Otzaria on Windows and macOS only (detected: linux)" etc.): the same 17 files run on a main worktree give the IDENTICAL 252 failing test names (diff empty). custom_apps_test.dart / custom_app_updates_test.dart: 0 failures.
NOT run: Windows CI / coverage job; other packages (untouched).

Pictures: shots/414-before-*.png (main) and shots/414-after-*.png (fix), rendered by the widget test shots/shots_414_test.dart (not part of the patch; DejaVu Sans loaded as "Segoe UI" because Segoe is Windows-only; two GitHub apps, the fake manager throws GithubRateLimitException with 29 minutes). check-all = the snack after "בדיקה לכולן"; detail = the app page after "בדיקה ברשת" (row "ברשת" + snack). The render printed snack texts: main → "כנראה אין חיבור" ×1, fix → "גיטהאב הגביל…" ×1. Images were not opened by the worker.
Note: offC's earlier REPLY-414 (NEEDS REPORT) is superseded by this result; the coordinator's log reading supplied the cause.
