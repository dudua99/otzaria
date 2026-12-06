## מה היה שבור
במצב HWND, תוכן שמוצג מעל התצוגה ושהמרכז שלו הוא טקסט לא נחשב "מכסה", ולכן חלון ה-HWND לא נחתך סביבו והתוכן נבלע מתחת לתוסף.
דוגמאות: טולטיפ עם `ignorePointer: false` (כמו בועת סרגל הניווט באוצריא, Otzaria/otzaria#6737), או תווית מצוירת עם טקסט שאינה בתוך IgnorePointer.

## הסיבה
ב-`_coveringRects` → `coveringAncestorsAt` עוברים על נתיב הפגיעה ובונים את קבוצת האבות של היעד הראשון.
פגיעה בטקסט מוסיפה לנתיב קודם את ה-`TextSpan` ורק אחריו את ה-`RenderParagraph`. `TextSpan` אינו `RenderObject`, ולכן `ancestor` היה null מיד, והפונקציה החזירה קבוצה ריקה ("לא מכוסה על ידי אף אחד").
מקור: 5b6a84485 (fix(windows): correct HWND overlay cuts and preview lifetime). הוא החליף את `isCoveredAt` מ-28e0b0f79, שהחזיר במקרה כזה "מכוסה", בקבוצת אבות, ומקרה ה-`TextSpan` נשאר עם קבוצה ריקה.

## התיקון
מדלגים על יעד שאינו `RenderObject` (הפסקה שלו מופיעה מיד אחריו בנתיב):
```dart
final target = entry.target;
if (target is! RenderObject) continue;
```

## בדיקות
ב-`test/custom_platform_view_hwnd_mode_test.dart`:
- חדש: `a painted label whose center is text respects the HWND cut` — תווית שחורה עם טקסט במרכזה נחתכת מהחלון.
- חדש: `a tooltip that does not ignore pointers cuts the view out` — טולטיפ עם `ignorePointer: false` חותך את החלון בגבולות הבועה.
- חדש (שלילי): `an ignored unpainted label respects the HWND cut` — טקסט בתוך IgnorePointer בלי רקע עדיין לא נחתך.

הרצת כל חבילת flutter_inappwebview_windows (`flutter test -j 1`):
- לפני התיקון (06b094957 + הבדיקות): 278 עברו, 2 נכשלו (שתי הבדיקות החיוביות החדשות, בלי clip).
- אחרי התיקון: 280 עברו, 0 נכשלו (Flutter 3.47.9 ו-3.50.1).
- ב-06b094957 בלי השינוי: 277 עברו.

`dart analyze` — אין הערות חדשות (4 הערות info קיימות בקובץ גם לפני השינוי). `dart format` נקי.

באפליקציה (ענף fix/nav-rail-tooltip-above-plugin-6737), `test/widgets/nav_rail_item_test.dart`: עם הפורק המתוקן 13/13; עם הפורק בלי התיקון 11 עברו, 2 נכשלו.

Refs Otzaria/otzaria#6737
