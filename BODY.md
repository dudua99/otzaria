## מה השתנה
בקובץ `test/pdf_book/pdf_scrollbar_test.dart` הוסרו שלוש בדיקות שהן כפילות של לולאת "כל הכיוונים" שבסוף אותו קובץ. לא נגעתי בקוד ייצור.

נבדק כל הקובץ (38 בדיקות): 35 נשארו, 3 הוסרו (כפילות).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה מיותרת | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 520e7967f | `pdf_scrollbar_test.dart:244` — "גלילה אנכית (ברירת מחדל) לא קורסת לפני חיבור" | `PdfScrollbar` (`lib/pdf_book/view/pdf_scrollbar.dart`) — 2 שימושים בייצור: `pdf_book_screen.dart:5016`, `book_preview_panel.dart:1051` | מרנדרת `PdfScrollbar(controller: PdfViewerController(), orientation: right)` ובודקת `takeException() == null` — בדיוק מה שהלולאה עושה ל-right. השם מטעה: ל-`orientation` אין ברירת מחדל (`required`) | `pdf_scrollbar_test.dart:~930` "כיוון ScrollbarOrientation.right לא קורס" | הוסרה |
| 2 | 520e7967f | `pdf_scrollbar_test.dart:259` — "גלילה אנכית שמאל לא קורסת לפני חיבור" | כנ"ל | אותו קלט ואותה טענה עבור left | "כיוון ScrollbarOrientation.left לא קורס" באותה לולאה | הוסרה |
| 3 | 520e7967f | `pdf_scrollbar_test.dart:365` — "PdfScrollbar (תחתון) לא קורס כאשר isReady=true אבל visibleRect זורק" | כנ"ל | `_UnreadyController` + bottom + pump אחד + `takeException() == null` — כמו הלולאה | "כיוון ScrollbarOrientation.bottom עם _UnreadyController לא קורס" | הוסרה |

הוכחת הסרה: בעותק עבודה בוטלה בדיקת `isReady` והוחלף ה-`catch` ב-`rethrow` ב-`pdf_scrollbar.dart` (שורות 202, 206, 547, 555) — הבדיקות שנשארו בקובץ נכשלות (17 כשלים, כולל כל ארבעת הכיוונים).

## בדיקות
- תיקיית `test/pdf_book` על base: 1280 עברו, 0 נכשלו. על הענף: 1277 עברו, 0 נכשלו (ההפרש = שלוש הבדיקות שהוסרו).
- כיסוי (`pdf_scrollbar_test.dart`): 907 שורות מכוסות בבסיס ו-907 בענף — אותה קבוצה בדיוק.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- `git diff --stat upstream/dev...HEAD`: קובץ אחד תחת `test/`.

<!-- SUITE -->
