## מה השתנה
בדיקות `test/semantic_search/`: הוסרו 4 בדיקות כפולות מ-4 קבצים (בלי שינוי ב-lib). נבדקו כל הקבצים בתיקייה לצורך זיהוי כפילויות בין קבצים.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0ebdde8d3 | semantic_compact_pardes_test.dart:192 "ההגדרות אינן מציגות בחירת מודל או שורת מודל" | `SemanticDataPanel` (lib/settings/panels/semantic_data_panel.dart) — מסך ההגדרות | רק `findsNothing` על שני מפתחות ועל טקסט שאינם קיימים ב-lib | test/settings/panels/semantic_catalog_panel_test.dart:108 — אותן שלוש טענות, בכמה רוחבים וערכות נושא | הוסרה — כפילות. מוטציה: `key: ValueKey('semantic-data-model-choice')` על ה-SettingsCard → נכשלות הבדיקות של catalog_panel |
| 2 | cef5d9412 | semantic_search_repository_test.dart:1667 "סגירת ה-bloc אינה מבטלת את ההורדה" | `SemanticSearchBloc.close` — דיאלוג הסמנטי | בודקת רק `phase == ready` אחרי close | semantic_search_bloc_test.dart:50 — בודקת גם `lastIsCancelled == false`, פתיחה מחדש והמשך | הוסרה — כפילות. מוטציה: `repository.cancelDownload()` ב-`close()` → נכשלת בדיקת bloc_test:50 |
| 3 | fc6e2456a | semantic_search_repository_lifecycle_test.dart:63 "retry must redownload an existing invalid model" | `_repairModel` ב-`SemanticSearchRepository` (קורא אחד לפחות בייצור) | `contains(endsWith('query.int8.onnx'))` — חלשה | אותו קובץ :158 "retry verifies hashes…" (רשימת כתובות מדויקת) | הוסרה — כפילות. מוטציה: `_repairModel &&` → `false &&` → נכשלת :158 |
| 4 | d6cbf1b14 | semantic_results_restart_races_test.dart:235 "a lasting semantic failure on a later page restarts the search" | `SemanticResultsBloc` שורה 333 — `fallbackKind` לא נקרא בנתיב הדפדוף | אותו קלט ואותה טענה (`offsets [0,30,0]`) כמו :203 | semantic_results_restart_races_test.dart:203; semantic_results_bloc_test.dart:353 | הוסרה — כפילות. מוטציה: הסרת `\|\| page.executedMode != _executedMode` → נכשלות :203 ועוד 2 בדיקות |

## בדיקות
- `test/semantic_search` + `test/settings/panels/semantic_catalog_panel_test.dart`: בסיס (upstream/dev) 700 עברו / 1 נכשלה; ענף 696 עברו / 1 נכשלה. ההפרש — בדיוק 4 הבדיקות שהוסרו. הכשלון הקיים ("מחיקה שנכשלה באמצע משאירה את סימן הבעלות" ב-semantic_models_test) זהה בשניהם.
- כיסוי: אין אף שורת lib שהייתה מכוסה בבסיס ואינה מכוסה בענף.
- `dart analyze` ו-`dart format` נקיים; רק קבצי test/ שונו; אין תגיות issue בבדיקות שהוסרו.

<!-- SUITE -->
