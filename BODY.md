# ביצועים: מעבר לתוכנה אחרת וחזרה אינו בונה מחדש את מסך ה-PDF

## מה היה
`_PdfBookScreenState.didChangeAppLifecycleState` קרא ל-`setState` בכל שינוי של מצב מחזור החיים. ב-Windows ובלינוקס כל מעבר לתוכנה אחרת שולח `inactive`, והחזרה שולחת `resumed`. לכן כל מסך PDF פתוח נבנה מחדש כולו פעמיים בכל מעבר כזה, גם בכרטיסייה שברקע.

הנראות (`_isPdfVisible`) לא משתנה במעבר הזה. היא תלויה רק בשאלה אם המצב הוא `hidden`, `paused` או `detached`. המנוע עובר תמיד בסדר resumed ↔ inactive ↔ hidden ↔ paused, ולכן הנראות משתנה רק במעבר בין `inactive` ל-`hidden`, כלומר במזעור ובשחזור.

## השינוי
- ה-`setState` הוסר מ-`didChangeAppLifecycleState`. שחרור התמונות ו-`textSearcher.isActive` נשארו שם, בכל שינוי מצב, כמו קודם.
- `AppLifecycleListener` של Flutter בונה מחדש רק ב-`onHide` וב-`onShow`, שהם בדיוק המעברים האלה. אין state חדש ואין השוואה חדשה בקוד שלנו: Flutter מזהה את המעבר. ה-listener נסגר ב-`dispose`.
- `_isPdfVisible` וה-getter שלו לא השתנו. לכן אין התנגשות עם speed87 (#8737), שנוגע בשורות שליד.

## מדידה
ספירת ווידג'טים שנבנו מחדש (`debugOnRebuildDirtyWidget`), מסך PDF אמיתי עם TabsBloc, ‏5 מעברים לתוכנה אחרת וחזרה:

| כרטיסייה | dev | ענף |
|---|---|---|
| מוצגת | המסך נבנה 10 פעמים, 7,280 ווידג'טים | 0, ‏0 |
| ברקע | המסך נבנה 10 פעמים, 7,110 ווידג'טים | 0, ‏100 (שינוי הפוקוס של Flutter) |

כלומר כ-1,450 ווידג'טים לכל מסך PDF פתוח בכל מעבר, ועכשיו 0. מזעור ושחזור עדיין מסתירים ומציגים את התצוגה (בדיקה נפרדת). נבדק גם מיזוג מקומי עם speed87: אותן תוצאות, והבדיקה של speed87 עוברת (0 בניות, 249 ווידג'טים).

## בדיקות
- חדש: `test/pdf_book/pdf_focus_change_rebuild_test.dart`. שתי בדיקות ספירה (כרטיסייה מוצגת וכרטיסייה ברקע) נכשלות על dev ‏d568bacbf ‏(Expected 0, Actual 10), ובדיקה שמזעור ושחזור עדיין מסתירים ומציגים את התצוגה, שעוברת בשניהם.
- `pdf_input_gestures_test.dart`: שתי בדיקות קפצו ישירות מ-`resumed` ל-`hidden` וחזרה. המנוע לא עושה את זה: `ServicesBinding` תמיד עובר דרך `inactive`, ו-`AppLifecycleListener` מסרב למעבר אחר (assert). הבדיקות עוברות עכשיו באותו סדר כמו המנוע, בקומיט נפרד. הבדיקות המתוקנות עוברות גם על dev (27/27).
- `flutter test -j 1 test/pdf_book` (138 קבצים):
  - dev עם הבדיקה החדשה: 1,341 עברו, 2 נכשלו (שתי בדיקות הספירה החדשות).
  - ענף לפני תיקון הבדיקות: 1,340 עברו, 3 נכשלו (שלוש הבדיקות של הקפיצה הישירה). אחרי התיקון `pdf_input_gestures_test.dart` ‏27/27 ו-`pdf_focus_change_rebuild_test.dart` ‏3/3.
- `flutter test -j 1 test/pdf_book test/tabs test/navigation` (בדיקה בלתי תלויה): ענף 3,238 עברו, 1 נכשלה; dev ‏d568bacbf ‏3,235 עברו, 1 נכשלה. אותה בדיקה נכשלת בשניהם (`navigation_repository_test.dart`, "מסד שאינו קריא": הסביבה רצה כ-root וקוראת קובץ בלי הרשאות). ההפרש הוא 3 הבדיקות החדשות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: יצא ב-0, ה-baseline לא השתנה.

## מה עוד נבדק ולא שונה
כל מאזיני `didChangeAppLifecycleState`, `AppLifecycleListener` ו-`onWindowFocus/onWindowBlur` ב-lib:
- `ReadingScreen` שומר היסטוריה וכרטיסיות בכל `inactive`, כלומר בכל מעבר לתוכנה אחרת (fd9b73c3b, "שמירת היסטוריה בסגירת התוכנה"). זו שמירה מכוונת מפני סגירה לא צפויה. השאלה אם להסתפק ב-`hidden` היא החלטה של המתחזקים.
- Flutter בדסקטופ מעביר את הפוקוס לשורש ב-`inactive` ומחזיר אותו ב-`resumed` (`FocusManager._appLifecycleChange`). זה מקור ה-100 ווידג'טים בכרטיסייה שברקע. זה לא קוד שלנו.
- שאר המאזינים מסננים לפי מצב ולא בונים מסך: `TalmudDafAvailability` (stat של קובץ ב-resumed), `WindowsSystemCaret`, `MiddleClickAutoscroll`, `ProgressiveScrolling`, `NavigationKeyTracker`, `CalendarTopBar`, `UnusedPluginsNotifier`, `PluginWebViewFocusRestorer`, `SqliteMemoryRelease`, `PluginRuntimeDispatcher` (רק במובייל), `AndroidUpdateHost`, `SemanticDwellBinding`, בדיקת העדכון ב-`onResume` (עם מרווח מזערי). `AppWindowListener.onWindowFocus` עושה עבודה זולה ומסתיים מיד אחרי ההפעלה הראשונה.

<!-- SUITE -->
