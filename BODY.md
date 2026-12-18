## גרירת טקסט נבחר: הטקסט נגרר עם הסמן, כמו בוורד ובדפדפן

### מה ראו עד עכשיו
התמונה שנגררת עם הסמן הייתה כרטיס קבוע של 240×44 עם שורה אחת של טקסט בגופן הממשק (`_preview` ב-`selected_text_drag.dart`, מאז d70b55acc, ‏#6780). המשתמש לא ראה בה את הטקסט שהוא גורר.

### מה Windows מציג בפועל (super_native_extensions המקומי, ‏`packages/super_native_extensions`)
- `lib/src/drag_internal.dart:20-48` ‏(`combineDragImage`): קנה המידה נלקח מ-`image.devicePixelRatio ?? 1.0`. התמונה שלנו נוצרה ב-`toImage(240, 44)` בלי devicePixelRatio, ולכן היא עברה כמו שהיא, 240×44 פיקסלים.
- `rust/src/win32/drag.rs:184-212`: התמונה מקבלת צל (`with_shadow(10)`) ונמסרת ל-`IDragSourceHelper::InitializeFromBitmap`. ‏`SHDRAGIMAGE.sizeDragImage` שווה לגודל הפיקסלים, ו-`ptOffset` שווה ל-(מקום הסמן פחות פינת התמונה) כפול devicePixelRatio.
- המשמעות: התמונה מוצגת, אבל במסך של 150% היא קטנה פי 1.5 ממה שהתכוונו (כ-160×29 נקודות), והסמן יושב 12 פיקסלים מהפינה השמאלית שלה, כלומר בסוף הטקסט העברי.
- ב-Linux ‏(`rust/src/linux/drag.rs:242-248`) אותו devicePixelRatio קובע את קנה המידה של ה-surface.

### התיקון
`buildSelectedTextDragPreview` מצייר את הטקסט הנבחר עצמו:
- עד 4 שורות, ו-"…" כשהטקסט ארוך יותר.
- הגופן והגודל של הקורא (`content.fontFamily` / `content.fontSize`), בכיוון RTL.
- הטקסט מסומן בצבע הבחירה של הנושא, על רקע שקוף למחצה. הרקע הוא תפקיד חדש במערכת העיצוב: `AppSurfaces.dragPreviewBackground`, המשטח ב-85%.
- הרוחב לפי השורה הארוכה, ועד 360.
- הציור ב-devicePixelRatio של המסך, ו-`image.devicePixelRatio` מסומן. כך super_native_extensions מעביר ל-Windows תמונה חדה בגודל הנכון.
- הסמן יושב בתחילת השורה הראשונה: בקצה הימני בעברית, ובשמאלי בטקסט LTR.
- רק 1000 התווים הראשונים נפרסים (יותר ממה שנכנס ב-4 שורות). בבחירה של 1.24 מיליון תווים בניית התמונה לוקחת 33ms, לעומת 2205ms לכרטיס של שורה אחת ב-dev, שפרס את כל הטקסט.

הגרירה עצמה לא השתנתה: הנתונים, הפעולה copy, ‏Esc ושמירת הבחירה נשארו כמו שהיו. לא נוספה הגדרה.

## צילומים
רינדור של התמונה הישנה והחדשה עם הפונקציות עצמן ועם קובצי הגופנים של האפליקציה, ב-Linux. כל תמונה מוצגת בגודל הפיקסלים שלה על רקע דף, והצלב האדום מסמן את מקום הסמן. זה לא צילום של גרירה חיה: הגרירה ב-Windows תיבדק במחשב.

| | לפני | אחרי |
|---|---|---|
| בהיר 1x | ![](https://raw.githubusercontent.com/dudua99/otzaria/8341a019a01b1998647b52afdc571ae9a71d8114/old_light_1x.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/8341a019a01b1998647b52afdc571ae9a71d8114/new_light_1x.png) |
| בהיר 2x | ![](https://raw.githubusercontent.com/dudua99/otzaria/8341a019a01b1998647b52afdc571ae9a71d8114/old_light_2x.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/8341a019a01b1998647b52afdc571ae9a71d8114/new_light_2x.png) |
| כהה 2x | ![](https://raw.githubusercontent.com/dudua99/otzaria/8341a019a01b1998647b52afdc571ae9a71d8114/old_dark_2x.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/8341a019a01b1998647b52afdc571ae9a71d8114/new_dark_2x.png) |

## בדיקות
- `test/text_book/view/selection/selected_text_drag_preview_test.dart` (חדש, 4 בדיקות):
  - מספר השורות גדל עד התקרה.
  - רוחב צמוד לטקסט קצר, ועד 360 לטקסט ארוך.
  - התמונה בגודל size×devicePixelRatio, ו-`image.devicePixelRatio` שווה 2.
  - הסמן בימין ב-RTL ובשמאל ב-LTR, בגובה השורה הראשונה.
  - ב-dev הבדיקה נכשלת: הפונקציה לא קיימת ב-dev, והתמונה שם היא כרטיס קבוע ב-1x.
- כל קובצי הבדיקה שמייבאים את `selected_text_drag.dart` או את אחד הקבצים שמייבאים אותו (197 קבצים: selection, הערות אישיות, צורת הדף, PDF, צורת הדף התלמודית, רשימת קישורים, design_system ועוד), `flutter test -j 1`: בענף 2467 עברו, 0 נכשלו, 0 דולגו; ב-dev ‏2463/0/0 (ההפרש הוא 4 הבדיקות החדשות).
- `test/theme` + `test/design_system`: בענף 2830/0/0, ב-dev 2830/0/0.
- `dart analyze` ו-`dart format` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, ו-baseline לא השתנה.

<!-- SUITE -->

Refs #7771
