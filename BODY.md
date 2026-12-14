## מה השתנה

בקובץ `test/data_providers/scan_result_test.dart` הוסרה בדיקה אחת שלא בדקה לוגיקה: היא בנתה `ScanResult` ובדקה שהשדות שנתנה לבנאי חוזרים כמות שהם. שלוש הבדיקות האחרות של הקובץ (הגטרים `isSuccess` / `hasPartialFailure` / `hasChanges`) נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת דבר | בדיקה מקבילה | פעולה (+ הוכחה) |
|---|---|---|---|---|---|---|
| 1 | 563f4fdea | scan_result_test.dart:38 — ScanResult retains detailed failures and updated book IDs | `ScanResult.failedDetails` / `updatedBookIds` (lib/data/data_providers/scan_result.dart): נצרכים ב-`custom_folders_bloc.dart` (4 שימושים) וב-`main_window_screen.dart` | `expect(result.failedDetails, [('ספר א', 'conversion failed')])` — ערך שהבדיקה עצמה העבירה לבנאי; שדות `final` ללא לוגיקה | custom_folder_add_worker_test.dart:174 (failedDetails מסריקה אמיתית); external_book_import_paths_test.dart:70, 91 (updatedBookIds) | הוסרה. הוכחה: הושמט `failedDetails` בבנאי — custom_folder_add_worker_test נכשלת; הושמט `updatedBookIds` — external_book_import_paths_test נכשלת (שתיהן מחוץ לבדיקה שהוסרה) |

## בדיקות

- test/data_providers: בסיס 621 עברו / 0 נכשלו / 2 דולגו; ענף 620 עברו / 0 נכשלו / 2 דולגו (ההפרש: הבדיקה שהוסרה).
- כיסוי: 0 שורות ב-lib שכוסו בבסיס ואינן מכוסות בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים.
- שינוי בקובץ אחד תחת test/ בלבד; אין בו תגיות issue.

<!-- SUITE -->
