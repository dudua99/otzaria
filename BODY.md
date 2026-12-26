## test/personal_notes/ (מנהל ההערות)

## מה השתנה
קובץ אחד: test/personal_notes/personal_notes_manager_loading_test.dart — הוסרה בדיקה כפולה אחת. נקראו במלואם 13 קבצים ב-test/personal_notes/, test/app_report/ ו-test/android_update/ (196 בדיקות לפי המקור, לולאות לא נספרו בנפרד); כל השאר נשארו. לא שונה קוד ב-lib/.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 711bfda5f | test/personal_notes/personal_notes_manager_loading_test.dart:664 'manual refresh wins over an older page response' | מנגנון הדור של מסך מנהל ההערות — `_invalidateSearch` ובדיקת הדור ב-`_runSearch` (lib/personal_notes/view/personal_notes_screen.dart:146-233), המסך `PersonalNotesManagerScreen` | בקשה ישנה (רענון אחרי שינוי) ורענון ידני חדש: התשובה החדשה מוצגת והישנה נדחית — אותו מנגנון ואותה תוצאה כמו בבדיקה אחרת, שבודקת בנוסף שלא נטענו ספרים ושהייצוא זמין; בקשה ישנה שנפתחה מרענון אחרי שינוי מכוסה גם היא | test/personal_notes/personal_notes_manager_loading_test.dart:562 'late page completion from an older refresh is ignored'; :640 'another write during query refresh is not lost' | הוסרה — כפילות. מוטציה: :233 בלי `generation != _notesLoadGeneration` — נכשלות :562, :640 ו-:616 |

## בדיקות
- test/personal_notes, בסיס upstream/dev f742cba60 מול הענף: עברו 1002 / דולגו 2 / 0 נכשלו → עברו 1001 / דולגו 2 / 0; ההפרש הוא הבדיקה שהוסרה.
- כיסוי (`--coverage test/personal_notes`): 21297 → 21295. שתי השורות (lib/migration/database/daos/database.dart:523 — כתיבה למסד שכבר שוחרר; lib/utils/file/docx_cache.dart:308 — כשל בכתיבת מטמון מסמך) אינן מגיעות מהבדיקה שהוסרה: הרצתה לבדה בבסיס משאירה את שתיהן ב-0; הן תלויות תזמון בבדיקות אחרות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- רק test/ השתנה; בבדיקה שהוסרה לא היה תג issue.

<!-- SUITE -->
