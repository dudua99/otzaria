## מה השתנה
בקובץ `test/pdf_book/pdf_scrollbar_test.dart` הוסרו שלוש בדיקות שהגוף שלהן זהה לבדיקות שבלולאת "כל הכיוונים" שבסוף אותו קובץ. לא נגעתי בקוד ייצור.

נבדק כל הקובץ (38 מקרי בדיקה): 35 נשארו, 3 הוסרו (כפילות).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה מיותרת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 9558bcf5a | `pdf_scrollbar_test.dart:244` — "גלילה אנכית (ברירת מחדל) לא קורסת לפני חיבור" | `PdfScrollbar` (`lib/pdf_book/view/pdf_scrollbar.dart`) — שני שימושים בייצור: `pdf_book_screen.dart:5004`, `book_preview_panel.dart:1053` | מרנדרת `PdfScrollbar(controller: PdfViewerController(), orientation: right)` ובודקת `takeException()` ריק — בדיוק מה שהלולאה עושה ל-right. גם השם מטעה: ל-`orientation` אין ברירת מחדל (הפרמטר חובה). | `pdf_scrollbar_test.dart:945` "כיוון ScrollbarOrientation.right לא קורס" | הוסרה — כפילות |
| 2 | 9558bcf5a | `pdf_scrollbar_test.dart:259` — "גלילה אנכית שמאל לא קורסת לפני חיבור" | כנ"ל | אותו קלט ואותה טענה עבור left | `:945` "כיוון ScrollbarOrientation.left לא קורס" | הוסרה — כפילות |
| 3 | 9558bcf5a | `pdf_scrollbar_test.dart:365` — "PdfScrollbar (תחתון) לא קורס כאשר isReady=true אבל visibleRect זורק" | כנ"ל | `_UnreadyController` + bottom + `pump` אחד + `takeException()` ריק — גוף זהה לבדיקה בלולאה | `:960` "כיוון ScrollbarOrientation.bottom עם _UnreadyController לא קורס" | הוסרה — כפילות |

הוכחת הסרה (בעותק עבודה של הקוד, הקובץ החדש):
- ב-`pdf_scrollbar.dart` נמחקה בדיקת `isReady` (שורה 202) וה-`catch` (שורה 206) הוחלף ב-`rethrow`: שתי הבדיקות 1–2 נכשלות בקובץ הישן, ובקובץ החדש נכשלות הבדיקות המקבילות "כיוון right/left לא קורס" (יחד עם כל ארבעת הכיוונים).
- רק ה-`catch` בשורה 206 → `rethrow`: הבדיקות "כיוון bottom/left/right/top עם _UnreadyController לא קורס" נכשלות בקובץ החדש — כלומר המסלול של בדיקה 3 עדיין שמור.

## בדיקות
- תיקיית `test/pdf_book` כולה, Flutter 3.50.1: בבסיס (upstream/dev 7ebeda0f2) 1275 עברו, 0 נכשלו. בענף 1272 עברו, 0 נכשלו. ההפרש = שלוש הבדיקות שהוסרו.
- בדיקה חוזרת (16.12) מול upstream/dev העדכני (161265224): בבסיס 1274 עברו, 0 נכשלו (מאז נמחק ב-dev קובץ בנצ'מרק אחד, `pdf_search_result_mapping_benchmark_test.dart`); הענף מתמזג נקי ב-dev, ואחרי המיזוג יחסרו בדיוק שלוש הבדיקות שהוסרו.
- כיסוי (`--coverage` על `pdf_scrollbar_test.dart`): 913 שורות lib מכוסות בבסיס ו-913 בענף — אותה קבוצה בדיוק, אף שורה לא איבדה כיסוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- השינוי רק ב-test/ (קובץ אחד, 49 שורות נמחקו). אין תגי issue בבדיקות שהוסרו.

<!-- SUITE -->
