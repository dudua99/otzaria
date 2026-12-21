## מה היה שבור

בחירת טקסט שנשארת פתוחה אחרי קליק ימני, מעבר לעמוד אחר (הגדרות, או כרטיסייה אחרת), ובנייה מחדש של האפליקציה בזמן הזה (למשל שינוי הגדרה של ערכת הנושא). בחזרה לעיון כל פריים זרק `Matrix4 entries must be finite` ב-`FollowerLayer.addToScene`, המסך הפסיק להתעדכן וכל לחיצה נכשלה. Esc, שמנקה את הבחירה, שחרר את המסך.

## הסיבה

- בדסקטופ ה-`contextMenuBuilder` של אזורי הבחירה מחזיר `SizedBox.shrink()`, אבל Flutter עדיין מציג אותו בסרגל משלו (`_SelectionToolbarWrapper` ← `CompositedTransformFollower`). הסרגל הריק נשאר כל עוד הבחירה קיימת.
- עמוד שנשמר חי מחוץ למסך (`KeepAlivePage` ב-PageView של העמודים הראשיים, וכרטיסיות העיון ב-PageView של `ReadingScreen`) מקבל מטריצת ציור אפס (`RenderSliverMultiBoxAdaptor.applyPaintTransform` → `setZero`).
- כשהסרגל נבנה מחדש באותו זמן, `SelectionOverlay.showToolbar` מחשב את ההיסט שלו כ-`-renderBox.localToGlobal(Offset.zero)`. עם מטריצת אפס `MatrixUtils.transformPoint` מחלק 0/0, וההיסט יוצא `Offset(NaN, NaN)`.
- בחזרה לעמוד ה-leader מצויר שוב, וה-follower מקבל transform לא סופי בכל פריים.

אין commit אחד שגרם לזה: הסרגל הריק בדסקטופ והעמודים שנשמרים חיים מחוץ למסך קיימים זמן רב. החריגה מופיעה רק כשהסרגל נבנה מחדש בזמן שהעמוד מחוץ למסך.

## התיקון

`OffscreenSelectionToolbarGuard` (קובץ חדש `lib/widgets/selection/offscreen_selection_toolbar.dart`): כשעמוד עובר מ"מוצג" ל"מחוץ למסך" הוא מסיר את סרגל ההקשר המוצג (`ContextMenuController.removeAny()`). בכל רגע מוצג רק סרגל אחד, והוא שייך לעמוד שיצא. כך אין follower שנבנה מחוץ למסך. הבחירה עצמה נשמרת, וקליק ימני נוסף מציג את התפריט כרגיל.

השומר נוסף בשני המקומות שבהם עמוד יוצא מהמסך:
- `MainWindowScreenState.excludeOffscreenPagesFromFocus` (ספרייה / עיון / הגדרות), ליד ה-`ExcludeFocus` הקיים;
- דפי הכרטיסיות ב-`ReadingScreen`, עם אותו תנאי `i != validIndex`.

`TabBarView` של חלונית המפרשים לא שומר את הכרטיסיות חיות, ולכן אזור בחירה שיוצא ממנו נהרס יחד עם הסרגל שלו.

Fixes #7959

## בדיקות

- בדיקה חדשה `test/widgets/selection/offscreen_selection_toolbar_test.dart` משחזרת את מסלול א: גרירה בוחרת פסוק, ואחריה קליק ימני. אחר כך מעבר להגדרות ובנייה מחדש של `MaterialApp`, ולבסוף חזרה. על upstream/dev היא נכשלת עם `Matrix4 entries must be finite` (היסט הסרגל `Offset(NaN, NaN)`). עם התיקון היא עוברת, והבחירה נשמרת.
<!-- SUITE -->
- `flutter test -j 1 test/navigation test/tabs test/widgets/selection test/text_book/view/selection`:
  - בענף: 2014 עברו, 1 נכשלה;
  - על upstream/dev: 2013 עברו, 1 נכשלה. התיקייה `test/widgets/selection` לא קיימת שם, ולכן הטעינה שלה נכשלת.
  - הכשל היחיד זהה בשניהם: `navigation_repository_test.dart` "מסד שאינו קריא נחשב ספרייה ריקה". הבדיקה רצה כ-root, ולכן הקובץ נשאר קריא.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, וה-baseline לא השתנה.
- `git merge-tree` מול 54 ה-PR הפתוחים: אין התנגשות חדשה. ‏#6319, ‏#6283 ו-#6220 מתנגשים כבר עם dev. ‏#7937, ‏#7417 ו-#7074 נוגעים באותם קבצים בלי התנגשות.

לא נבדק: מסלול ב שבדיווח (קישור שמעביר כרטיסייה קיימת, ואז גלילה בחלונית המפרשים) לא שוחזר בנפרד. התיקון מכסה אותו אם הסרגל שייך לכרטיסייה שיצאה מהמסך. גם התנהגות release לא נבדקה: ה-assert קיים רק ב-debug.
