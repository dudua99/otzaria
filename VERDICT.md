READY — #479 only: patch for option א of prbody/offA-fix (the other worker's VERDICT, 10:32Z, recommends exactly this: counts follow the search, no hiding).
Complements prbody/offA-fix (NOT READY: #470 #454 #302 #417 NEEDS REPORT, #471 DECISION) — for those issues use that table, not this one. Both runs started at the same time under different claim keys (claim/fix-offA there, claim/offA here).
base: Otzaria/Otzaria_Offline_update main @ 3dd8c81 (21.12). Patch: patches/0001-479.patch (author dudua99, no attribution). Local branch fix/plugin-category-count-search-479 @ 6bb33db; the patch is the deliverable.
Scope: counts follow the text search only (not the install/status/tag filters), chips with 0 stay visible; the standalone store program (otzaria-plugin-store screens.js:413) is NOT changed here — a separate patch there if the maintainers want the same.
Open PRs checked via refs/pull/*/head (#480 #486 #487 #424): none touches #479.
Extra facts for the other issues, in addition to prbody/offA-fix: #470 — app_session.dart:144-148 (installedAppVersion = currentVersion ?? latestVersion) and the compatibility code are identical in v0.30.0 and main; the 0.30 diagnostics already contain plugins.appVersion + inventory[].targetVersion/status/compatibleWith/mirroredVersions for the plugin (plugins_module_controller.dart diagnostics), which decide it. #417 — the same inventory fields for the two plugins decide incompatible vs rejected vs failed; main has #353 rejected-file diagnostics + retry (594f099, after 0.30).

| issue | verdict | evidence |
|---|---|---|
| #479 | FIX | `launcher_app/lib/src/screens/plugins/plugin_filters_bar.dart:195,204` counted `pluginsIn(category).where(inActiveSection)` with no search text, while the list (`_filterIn`, plugins_module_controller.dart) filters by `normalizeStoreQuery(search)`. New `countIn()` uses the same match. Test fails on main (Expected 1, Actual 2), passes after. BODY-479.md, REPLY-479.md, shots/before.png + shots/after.png. |

Commands run (launcher_app, Flutter 3.47.2 on Linux, as root):
- `flutter pub get --enforce-lockfile` OK.
- `flutter test --no-pub test/plugin_store_test.dart --plain-name '#479'`: FAIL on main (Expected <1>, Actual <2>), PASS with the fix.
- `flutter test --no-pub` plugin_store, plugins_controller, plugin_trust_sections, plugin_visibility, plugin_download_filter_page: 210 passed. plugin_store_test.dart alone on the final commit: 84 passed.
- Full `flutter test --no-pub` in launcher_app: 3569 passed, 285 skipped, 253 failed: 252 in 17 other files (app_shell, screens, shell_module_ports, cancelled_download_refresh, error_reports, ...) + the temporary shot test. The same 17 files on main without the fix: same files fail, with as many or more failures (screens 82 vs 77, error_reports 12 vs 11) — Linux/root environment, not this change.
- `flutter analyze --no-pub --no-fatal-infos`: 1 info, pre-existing, test/app_session_test.dart:3755.
- `dart format --set-exit-if-changed` on the 3 files: 0 changed.
NOT run: Windows build, the Windows CI shards, the reporter's real store.
Shots: shots/before.png (main) and shots/after.png (fix), both after typing "ביוגרפיות" with 2 categories; rendered by a temporary widget test in plugin_store_test.dart (matchesGoldenFile, --update-goldens), DejaVu Sans loaded as Segoe UI/Roboto, 1100x700; that test is not in the patch. Not viewed by the worker.
