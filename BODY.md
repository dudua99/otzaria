## מה השתנה
בדיקות `test/semantic_search/`: הוסרו 4 בדיקות כפולות מ-4 קבצים, בלי שינוי ב-lib. כל הקבצים בתיקייה נבדקו כדי למצוא כפילויות בין קבצים.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק ומי משתמש בו היום | למה היא מיותרת היום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 0ebdde8d3 | semantic_compact_pardes_test.dart:192 "ההגדרות אינן מציגות בחירת מודל או שורת מודל" | `SemanticDataPanel` (lib/settings/panels/semantic_data_panel.dart), מוצג במסך ההגדרות (system_settings_tab.dart:646) | שלוש טענות `findsNothing` על שני מפתחות ועל טקסט שלא קיימים ב-lib, וגם `installRequests` ריק. הטענה האחרונה לא תפסה הורדה אוטומטית בפתיחת הכרטיס (מוטציה: `enableAndDownload()` ב-`_onStarted`, והבדיקה עדיין עוברת) | test/settings/panels/semantic_catalog_panel_test.dart:108: אותן שלוש טענות, בשני רוחבים ובשלוש ערכות נושא | הוסרה, כפילות. מוטציה: `ValueKey('semantic-data-model-choice')` בכרטיס, ו-12 בדיקות ב-catalog_panel נכשלות. ההורדה האוטומטית שבמוטציה נתפסת ב-5 בדיקות אחרות (semantic_search_bloc_test, semantic_search_dialog_test) |
| 2 | cef5d9412 | semantic_search_repository_test.dart:1667 "סגירת ה-bloc (סגירת הדיאלוג) אינה מבטלת את ההורדה" | `SemanticSearchBloc.close` (דיאלוג החיפוש search_dialog.dart:382 וכרטיס ההגדרות) | בודקת רק `phase == ready` ו-`pausedByUser == false` אחרי הסגירה | semantic_search_bloc_test.dart:50: בודקת גם ש-`isCancelled` שקרי, ושפתיחה מחדש מציגה את ההורדה ממשיכה עד הסיום | הוסרה, כפילות. מוטציה: `repository.cancelDownload()` בתוך `close()`, ו-bloc_test:50 נכשלת |
| 3 | fc6e2456a | semantic_search_repository_lifecycle_test.dart:63 "retry must redownload an existing invalid model" | `_repairModel` ב-`SemanticSearchRepository` (משמש ב-4 מקומות בייצור) | הטענה `contains(endsWith('query.int8.onnx'))` חלשה, ואותו נתיב (כשל `modelInvalid` בפתיחה ואחריו הורדה חוזרת) | אותו קובץ :158 "retry verifies hashes…": רשימת כתובות מדויקת, ובלי אימות חוזר בפעם השנייה | הוסרה, כפילות. מוטציה: `(_repairModel &&` ← `(false &&` באימות הקבצים, ו-:158 נכשלת |
| 4 | d6cbf1b14 | semantic_results_restart_races_test.dart:235 "a lasting semantic failure on a later page restarts the search" | `SemanticResultsBloc` (semantic_search_tab.dart:98), שורה 333 | אותו קלט ואותה טענה (`offsets [0,30,0]`) כמו ב-:203. ההבדל היחיד הוא ערך `fallbackKind` (`reindexRequired` במקום `queryFailed`), אבל ה-bloc בודק רק אם `fallbackKind != null` (שורה 262), כך שזה אותו נתיב | semantic_results_restart_races_test.dart:203, semantic_results_bloc_test.dart:353 | הוסרה, כפילות. מוטציה: הסרת `\|\| page.executedMode != _executedMode`, ו-3 בדיקות נכשלות |

## בדיקות
- `test/semantic_search` + `test/settings/panels/semantic_catalog_panel_test.dart` (`tool/flutter_test_in_ram.sh -j 1`):
  - בסיס (upstream/dev): 700 עברו, 1 נכשלה.
  - ענף: 696 עברו, 1 נכשלה.
  - ההפרש הוא בדיוק 4 הבדיקות שהוסרו. הכשלון הקיים ("מחיקה שנכשלה באמצע משאירה את סימן הבעלות" ב-semantic_models_test) זהה בשניהם ונובע מהרצה כ-root.
- כיסוי (`--coverage` על אותן תיקיות): אף שורה ב-lib של החיפוש הסמנטי או של כרטיס ההגדרות לא הייתה מכוסה בבסיס ונהייתה לא מכוסה בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים על 4 הקבצים. השתנו רק קבצים תחת test/, ואין תגיות issue בבדיקות שהוסרו.

<!-- SUITE -->
