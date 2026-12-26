## מה היה שבור
בספרי PDF אפשר היה לבחור בגרירה את שם הספר (והמיקום) בסרגל העליון. בספרי טקסט הבחירה הזאת בוטלה ב-#6776, ובספרי PDF היא נשארה.

## סיבת השורש
ב-`_buildPdfCenter` ב-`lib/pdf_book/view/pdf_book_screen.dart` הכותרת עטופה ב-`AppSelectionArea`. העטיפה שם עוד מלפני העברת הקובץ ל-`view/` (6d7f72da4). `SelectionArea` הוחלף ב-`AppSelectionArea` ב-856276fd9. ב-#6776 הוחלט לבטל את הבחירה בכותרת, אבל התיקון (8baf01c39, PR #6824) הסיר את העטיפה רק בקורא הטקסט. זו לא רגרסיה: הקוד הזה לא נגע ב-PDF.

## התיקון
הסרת `AppSelectionArea` סביב הכותרת ב-`_buildPdfCenter`, ואיתה הייבוא שהתייתם. התצוגה המשולבת משתמשת באותה כותרת, כך שהתיקון חל גם עליה. טקסט עמודי ה-PDF עצמם עדיין ניתן לבחירה ולהעתקה כמו קודם. המראה של הסרגל לא השתנה.

Fixes #8235

## בדיקות
- `test/pdf_book/pdf_toolbar_book_title_test.dart`: הבדיקה מוצאת עכשיו את הכותרת דרך `AppTopBarTitle` (ולא דרך `AppSelectionArea`) ומוודאת שאין `SelectableRegion` מעל הכותרת. כל 5 המקרים, כולל התצוגה המשולבת, נכשלים על dev (`Expected: <0> Actual: <1>`) ועוברים עם התיקון.
- `flutter test -j 1 test/pdf_book` (135 קבצים): בענף 1310 עברו, 0 נכשלו, 0 דולגו. ב-dev (עם הבדיקה המקורית): 1310 עברו, 0 נכשלו, 0 דולגו. הבדיקה המעודכנת על dev: 0 עברו, 5 נכשלו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם נקיים. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, ה-baseline לא השתנה.

<!-- SUITE -->
