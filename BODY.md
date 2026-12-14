## מה נבדק
תיקיית `test/widgets/` (קבצי הרמה העליונה בלבד, 79 קבצים פחות 3 שבבעלות PR פתוח ללא נגיעה): נסרקו כל הקבצים בסריקה אוטומטית (בדיקות בלי expect, assertions חלשים, שמות חוזרים בין ובתוך קבצים) ונקראו לעומק הקבצים החשודים. ~910 בדיקות בתיקייה.
תוצאה: 4 בדיקות שאינן KEEP — 3 הסרות כפילות (קובץ שלם), 1 חיזוק. שאר הבדיקות KEEP.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | b3e651644 | test/widgets/app_top_bar_text_scale_test.dart:41 — "1.0 ו-1.15 גדלים כרגיל" | AppTopBarTitle / AppTopBar.maxTextScale — 6 קבצי lib מלבד קובץ ההגדרה (עיקרי: pdf_book_screen, settings_screen, text_book_screen) | אותה כותרת AppTopBarTitle בגודל 20 ברוחב 400, אותו קלט ואותה הקצאה; הקובץ הוא תת-קבוצה מדויקת של קבוצת AppTopBarTitle בקובץ המקביל | test/widgets/app_top_bar_title_scale_test.dart:49 | הוסרה (כל הקובץ) |
| 2 | b3e651644 | app_top_bar_text_scale_test.dart:47 — "1.5 נעצר בגובה של 1.3" | כנ"ל | כנ"ל (אותם קלטים 1.3/1.5/1.0) | app_top_bar_title_scale_test.dart:56 | הוסרה |
| 3 | b3e651644 | app_top_bar_text_scale_test.dart:47 — "2.0 נעצר בגובה של 1.3" | כנ"ל | כנ"ל | app_top_bar_title_scale_test.dart:56 | הוסרה |
| 4 | f5b1fed9a | test/widgets/app_dropdown_field_test.dart:201 — "onSelected=null משאיר את השדה כמושבת" | AppDropdownField — 18 קבצי lib מלבד קובץ ההגדרה (עיקרי: printing_screen) | הבדיקה רק מחפשת שוב את השדה שהוצג (`expect(find.byType(AppDropdownField<String>), findsOneWidget)`) ולא בודקת שהוא מושבת | אין | חוזקה: שני פריטים ואחרי הקשה `find.text('בית')` חייב להיעדר. מוטציה: הסרת שני התנאים `widget.onSelected == null` (שורה 127) ו-`widget.onSelected != null` (שורה 195) ב-lib/widgets/misc/app_dropdown_field.dart — הבדיקה הישנה עוברת, החדשה נכשלת |

הערה: בבדיקה הסמוכה "רשימה ריקה לא פותחת תפריט" (שורה 180) ההצהרה `selected isFalse` גם היא חלשה (אף פתיחת תפריט לא קוראת ל-onSelected); לא שונתה כי לא נמצאה מוטציה שמבדילה — מוזכרת להחלטה.

## קוד מת (לא שונה ב-PR הזה)
לא נמצא.

## בדיקות
- `tool/flutter_test_in_ram.sh test/widgets/*_test.dart`: בסיס (upstream/dev) 910 עברו, 0 נכשלו; ענף 907 עברו, 0 נכשלו. ההפרש = 3 הבדיקות שהוסרו בדיוק.
- כיסוי (app_top_bar_*, app_dropdown_field, בסיס מול ענף): 0 שורות lib שכוסו בבסיס ואינן מכוסות בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ שנגע: נקי. `git diff --stat`: רק קבצי test/.

- בדיקת QA עצמאית: לשלוש ההסרות הורצו שלוש מוטציות ב-lib/widgets/navigation/app_top_bar.dart. אחרי כל אחת מהן הקובץ המקביל app_top_bar_title_scale_test.dart נכשל: תקרה 5.0 במקום 1.3 (2 מתוך 4 נכשלות), maxScaleFactor 1.0 (3 מתוך 4), והסרת העטיפה withClampedTextScaling (2 מתוך 4). לחיזוק: המוטציה שבטבלה משאירה את הבדיקה הישנה עוברת, והחדשה נכשלת.

<!-- SUITE -->
