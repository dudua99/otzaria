## הבעיה
בסרגל הניווט, קיצור מקלדת ארוך בבועה (למשל `CTRL + SHIFT + F`) נשבר לכמה שורות (#6737).

## הסיבה
ב-76fc063a7 (‏#6001) הבועה הוגבלה לרוחב הסרגל (`constraints` + `positionDelegate`), ואחר כך ב-31fb80321 רק ב-Windows. המטרה הייתה שהבועה לא תיבלע מתחת ל-WebView של תוסף במצב HWND (חלון נייטיב שמעל Flutter). קיצור ארוך לא נכנס ברוחב הזה ונשבר לשורות.

palmoni5 החליט שהבועה צריכה להופיע מעל התוסף, ולא להידחס לתוך הסרגל.

## התיקון
כבר יש מנגנון שמציג תוכן Flutter מעל WebView במצב HWND. הוא נמצא בפורק Otzaria/flutter_inappwebview (b9d64efa4, 5b6a84485): `CustomPlatformView._coveringRects` מחפש תוכן Flutter שמכסה את התוסף, וחלון התוסף נחתך סביבו (`setHostWindowClip`) עם צילום של הדף מתחתיו.
- הבועה בסרגל מקבלת `ignorePointer: false`, כדי שהמנגנון יזהה אותה כמכסה. ב-`Tooltip` עם `message` ברירת המחדל היא `true`, והמנגנון מדלג על `IgnorePointer`.
- התיחום לרוחב הסרגל ו-`_railTooltipPosition` נמחקו, והבועה חוזרת לשורה אחת.
- תלוי בתיקון של שורה אחת בפורק (`fork-patch.diff`): בלולאת `coveringAncestorsAt`, יעד פגיעה שאינו `RenderObject` (ה-`TextSpan` שבטקסט הבועה) מחזיר היום קבוצה ריקה. לכן אף תוכן שבמרכזו טקסט לא נחשב מכסה. בתיקון מדלגים על יעד כזה.

הבדיקה הישנה "גבולות טולטיפ בסרגל הניווט" בדקה שהבועה נשארת בתוך הסרגל. היא הוחלפה בבדיקה של הקיצור בשורה אחת ושל חלון התוסף (`CustomPlatformView` אמיתי במצב HWND, עם ערוצים מדומים כמו בבדיקות הפורק) שנחתך סביב הבועה. הבדיקה רצה ב-RTL רגיל וב-LTR קומפקטי.

Closes #6737

## בדיקות
- `flutter test -j 1` על nav_rail_item_test, nav_rail_column_test, redundant_tooltip_test, a11y_guidelines_test, accessibility_contract_test, text_scale_contract_test:
  - הענף עם הפורק המתוקן: 194 עברו, 0 נכשלו.
  - הענף עם הפורק הנוכחי (d56dcc4eb): 192 עברו, 2 נכשלו (שתי הבדיקות החדשות; חלון התוסף לא נחתך).
  - הבסיס upstream/dev: 194 עברו, 0 נכשלו. הבדיקות החדשות נכשלות שם: הקיצור בגובה 168 פיקסלים, כלומר בכמה שורות.
- בדיקות הפורק `custom_platform_view_hwnd_mode_test.dart`: ‏38/38 עברו עם התיקון וגם בלעדיו.
- `dart analyze` ו-`dart format` נקיים, ו-ui_lint בלי הפרות חדשות.

<!-- SUITE -->
