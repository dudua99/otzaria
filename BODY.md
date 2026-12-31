## מה השינוי?
מהירות: כשנפתח או נסגר דיאלוג או תפריט מעל מסך הקריאה, כל ה-build של מסך הקריאה רץ שוב, כולל העוטפים של כל טאב פתוח, גם כשהספרים עצמם במטמון. הסיבה: `ReadingScreen.didChangeDependencies` קרא ל-`ModalRoute.isCurrentOf(context)` ולכן כל המסך נרשם כתלוי במצב ה-Route.

עכשיו רק רכיב קטן בראש המסך, `RouteStatusScope` (ב-`lib/navigation/side_panels/content_covered.dart`), תלוי במצב ה-Route. הוא קורא ל-`_onRouteStatusChanged` עם אותה לוגיקת מיקוד שהייתה ב-`didChangeDependencies`, ו-`isContentCovered` / `isRouteCurrent` שואלים דרכו. ההמשך של #8480 (#8418).

## מדידה (ווידג'טים שנבנים מחדש במחזור פתיחה+סגירה)
| מה | לפני | אחרי |
|---|---|---|
| דיאלוג, 12 טאבים: מסך הקריאה מחוץ לספרים | 748 | 76 |
| דיאלוג, 12 טאבים: סה"כ | 1203 | 531 |
| תפריט קופץ, 4 טאבים: מסך הקריאה | 332 | 28 |
| הודעה קופצת / טולטיפ | 82 / 0 | 82 / 0 |

## בדיקות
- בדיקת ספירה חדשה ב-`test/tabs/reading_screen_background_resize_test.dart`: נכשלת על dev ועוברת בענף.
- כל קובצי הבדיקה שמייבאים את `reading_screen.dart` או את `content_covered.dart` (1159 בדיקות): ענף 1159/0, dev 1158/1 (רק הבדיקה החדשה).
- analyze, format, ui_lint: נקי.
