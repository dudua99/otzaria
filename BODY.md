## מה השתנה
בקובץ `test/data_providers/scan_result_test.dart` הוסרה בדיקה אחת שלא בדקה לוגיקה: היא בנתה `ScanResult` ובדקה שהשדות שהעבירה לבנאי חוזרים כמות שהם. שלוש הבדיקות האחרות בקובץ (הגטרים `isSuccess` / `hasPartialFailure` / `hasChanges`) נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת דבר | בדיקה מקבילה | פעולה (+ הוכחה) |
|---|---|---|---|---|---|---|
| 1 | 563f4fdea | scan_result_test.dart:38 "retains detailed failures and updated book IDs" | `ScanResult.failedDetails` / `updatedBookIds` (`lib/data/data_providers/scan_result.dart`) — נקראים ב-`custom_folders_bloc.dart` (5), `file_sync_service.dart` (2), `database_library_provider.dart` (2), `background_db_sync_worker.dart`, `main_window_screen.dart` | `expect(result.failedDetails, [('ספר א', 'conversion failed')])` — הערך שהבדיקה עצמה העבירה לבנאי; שדות `final` בלי לוגיקה | `custom_folder_add_worker_test.dart` (failedDetails מסריקה אמיתית); `external_book_import_paths_test.dart` (updatedBookIds) | הוסרה — לא בודקת דבר. הוכחה: הבנאי מתעלם מ-`failedDetails` → נכשלת "קובצי התיקייה הנלווים נקלטים ב-isolate ולא בחיבור הממשק"; הבנאי מתעלם מ-`updatedBookIds` → נכשלות שתי בדיקות ב-`external_book_import_paths_test.dart` |

## בדיקות
- `test/data_providers/` (כל התיקייה): בסיס 621 עברו / 0 נכשלו / 2 דולגו; ענף 620 / 0 / 2. ההפרש הוא בדיוק הבדיקה שהוסרה.
- כיסוי (lcov של אותה תיקייה): 10165 שורות lib מכוסות בבסיס ו-10165 בענף; אף שורה לא איבדה כיסוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. השינוי בקובץ בדיקה אחד בלבד, ללא שינוי בקוד האפליקציה.

<!-- SUITE -->
