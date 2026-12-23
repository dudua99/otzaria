READY
QA of prbody/offD-fix (Otzaria/Otzaria_Offline_update#414). The fix is right. I found one bug and fixed it in a second commit: 0002-414.patch. PR #489 (branch of the coordinator, head 3ede5b3) has exactly the tree of 0001. To update it, run `git am 0002-414.patch` on top of 3ede5b3. Checked: it applies cleanly and gives the tested tree.

PR title (unchanged): תוכנות נוספות: הגבלת בקשות של גיטהאב אינה "אין חיבור לרשת" (#414). Fixes #414.
Commits: 0001 = 875b495 (the producer's patch, unchanged), 0002 = 7735252, on main 3dd8c81.

The bug QA found: the controller stored the reason as text that was already translated (`_onlineFailureTexts`). The launcher can change the language at runtime (`AppL10n.use` from SettingsController). After a change, the card "ברשת" and the summaries kept showing the reason in the old language. Fix: the controller stores the error (`_onlineFailures`) and turns it into text in `onlineFailureText()` each time it is read (`knownFailureText`, and `null` for failureNetwork). This also removes the branching from the catch block. 0002 also adds the test `#414: הסיבה מוצגת בשפה שנבחרה גם אחרי החלפת שפה`. It FAILS on the original patch (it expects the English text and gets the Hebrew one) and passes with 0002.

Checked:
- Fail on base: 3 of the 4 tests of the producer fail on main 3dd8c81 (the API lines were commented out so the file compiles). The guard test passes. All 5 pass at the QA head.
- The real path: the GitHub source of custom apps (github_app_client.fetchReleases → githubGetJson → githubGet) throws `GithubRateLimitException` on 403/429 with retry-after or remaining=0. So the reporter's case reaches the new code. The fake in the test throws the same type.
- `downloadAllOutdated`: `_checkEach` checks in order and stops on a cancel, so `unchecked.skip(checkedNow)` is right. The counts checked/notChecked are consistent: an app that failed before and was not reached because of a cancel counts as notChecked, not as checked.
- Related tests (every file that imports the touched files, 7 files: app_session, app_shell, custom_app_categories_dialog, custom_app_download_progress, custom_app_updates, custom_apps, home_page), Linux, Flutter 3.47.2 (CI pin). QA head +562 ~4 -96. Base +557 ~4 -96. The 96 failure names are IDENTICAL on both: they are Linux-only failures ("The launcher can install Otzaria on Windows and macOS only"). None of them is in custom_app*. The +5 are the 5 new tests.
- `flutter analyze --no-pub --no-fatal-infos` (as in CI): 1 info, the same one that is on main (test/app_session_test.dart:3755). `dart format --set-exit-if-changed lib test`: 0 changed.
- Merge: main has not moved (3dd8c81). Open PRs #480 #486 #487 #488 do not touch these files and merge cleanly. #489 is our own PR with the same commit.
- No new setting, no new strings, `onlineState` untouched. It is a bug fix, so no CHANGELOG entry (AGENTS.md: "Bug fixes alone require neither a changelog entry...").
Not checked: Windows / full CI. The minutes in the rate-limit text stay as they were at the time of the check: the exception holds retryAfter. This is the same as everywhere else that shows this exception. The pictures of the producer (widget renders) still apply, because 0002 does not change what is shown.
