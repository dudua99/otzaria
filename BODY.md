## ניקוי: הסרת קוד שאף אחד לא משתמש בו

ה-PR הזה מסיר ארבעה דברים שנשארו בקוד בלי שום שימוש. אין כאן שינוי בהתנהגות. כל הסרה נמצאת ב-commit נפרד.

| מה | איפה | למה זה בטוח |
|---|---|---|
| `registerSqliteAutoExtension` ושלושת הקבצים שלה | `lib/data/sqlite/sqlite_auto_extension{,_io,_stub}.dart` | אף קובץ לא מייבא אותם. הקורא היחיד היה מנוע החיפוש הישן, והוא הוסר ב-#8213 (e34af2750) |
| `RetryableInit` | `lib/data/data_providers/tantivy_data_provider.dart` | אין לה שימוש, גם לא בבדיקות. השימוש האחרון הוסר ב-#8213 |
| `migrationLinesToText` (וגם ייבוא `line.dart` שרק היא השתמשה בו) | `lib/migration/models/model_adapters.dart` | `sqlite_data_provider` הפסיק לקרוא לה ב-2949037de |
| `decodePatchToFile` | `lib/utils/file/zstd_patch_decoder.dart` | הקורא היחיד עבר ל-`decodePatchVerifiedToFile` ב-e2ec6c062 |

בסך הכול נמחקו 71 שורות ונוספה שורה אחת (dart format מוסיף שורה ריקה בין קבוצות הייבוא).

### איך בדקתי שאין שימוש
- חיפשתי כל שם בכל המאגר: `lib`, `test`, `integration_test`, `tool`, `packages`, התיעוד, וקבצי ה-JSON וה-JS של התוספים. נמצאה רק ההגדרה עצמה.
- אף אחד מהשמות האלה הוא לא שם שגשר התוספים חושף, ואין לו מחרוזת שמשתמשים בה לקריאה דינמית. ה-API הציבורי של התוספים לא השתנה.
- ב-diff של כל 71 ה-PR הפתוחים אין שימוש חדש באף אחד מהשמות.

### מה השארתי בכוונה
- `isPunctuationOnlyAnchor` (`note_anchor_utils.dart`) ו-`resetPrivateUpdateDirectoryForTesting` (`my_update_widget.dart`): גם להם אין שימוש, אבל PR פתוח משנה את הקבצים שלהם.
- `_isInvisible` ו-`_isAttachedMark` ב-`semantic_search/engine/embedded_text.dart` זהים לפונקציות ב-`text_manipulation.dart`. הם נשארו כפולים בכוונה, כי הקובץ צריך להישאר זהה תו בתו ל-crate של המנוע. שאר הכפילויות נמצאות בקבצים ש-PR פתוח משנה.

## בדיקות
- `flutter analyze` על כל הפרויקט: אין בעיות.
- `dart format --set-exit-if-changed` על הקבצים ששונו: נקי. גם `dart tool/ui_lint_cli.dart`: נקי, וה-baseline לא השתנה.
- הרצתי 12 קבצי בדיקה קשורים עם `flutter test -j 1`: tantivy_data_provider, tantivy_indexed_books_read_failure, zstd_patch_decoder_safety, zstd_patch_decoder_verified, attached_update_delta_applier, attached_update_end_to_end, sqlite_data_provider_quick_preview/schema_gate/write_session, sqlite_memory_release, book_text_reader, library_index_life.
  - בענף: 119 עברו, 16 דולגו, 2 נכשלו.
  - ב-dev (df9820af5): 119 עברו, 16 דולגו, 2 נכשלו.
  - שני הכשלונות זהים בשניהם: אלה הבדיקות של library_index_life שמדמות קובץ שאי אפשר למחוק, והן נכשלות כשהבדיקות רצות כ-root.
- `git merge-tree` מול כל 71 ה-PR הפתוחים: אין התנגשות חדשה לעומת dev.

- בדיקה עצמאית (QA): כל 49 קבצי הבדיקה שמייבאים את הקבצים ששונו, בענף ובבסיס df9820af5: אותן תוצאות בדיוק, 1219 עברו, 3 דולגו, 3 נכשלו. אותם 3 כשלונות בשני הצדדים, כולם תלויי ריצה כ-root.
- כל החבילה ב-CI (flutter_tests.yml, 5 רסיסים ו-Windows), ענף מול df9820af5: זהה. 40519 עברו ו-195 דולגו. ב-Windows: 25 עברו ו-16 דולגו.

<!-- SUITE -->
