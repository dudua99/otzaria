## הבעיה
כשבוחרים בקורא כמה שורות שמתחילות במספר ("6.", "7.", "8."), המספר נבחר רק בשורה הראשונה. בשאר השורות הספרה נשארת מחוץ לבחירה ולא מועתקת.

## הסיבה
זה באג של Flutter, והוא כבר מדווח: flutter/flutter#196327 (התיקון flutter/flutter#196335 ממתין לבדיקה). כשקצה הבחירה נמצא מעל פסקה או מתחתיה, Flutter לוקח פינה של המלבן של תיבות הטקסט (ב-RTL: הפינה הימנית העליונה). בשורה שמתחילה בספרה, הפינה הזו היא סוף הספרה ולא תחילת הטקסט, ולכן הבחירה מתחילה בהיסט 1.

לאפליקציה כבר היה מעקף זמני לזה, ב-`getPositionForOffset` של `selection_fill_text.dart` (2843843179, 62d95d53a8). הוא השווה את הפינה ל-0 ולגובה הפסקה. אבל Flutter מודד את הפינה מול תיבות הטקסט בגובה max, ובקורא ה-strut שמקבע את גובה השורה (`exactLineHeightStrut`) מוריד את ראש התיבות: בשורה בגובה 37.5 התיבות מתחילות ב-0.5. הפינה נפלה ב-0.5, כלומר בתוך הפסקה, והמעקף לא פעל.

## התיקון
המעקף משווה עכשיו את הפינה לראש התיבה הראשונה ולתחתית האחרונה, כלומר לאותו מלבן שממנו Flutter לוקח את הפינה. התיבות נשמרות עד הפריסה הבאה. המעקף נשאר רק ל-RTL, וה-TODO להסיר אותו כש-flutter#196327 יתוקן נשאר, עם קישור לבאג.

Closes #6769

## צילומים מהאפליקציה
הבנייה ל-Linux על Xvfb, ספריית v41, "דור המלקטים על יורה דעה" שורות 118861–118863. גרירה מאמצע שורה 8 עד שורה 6.

לפני (upstream/dev): הלוח לא מכיל "7. אברבנאל" ולא "8. כלי".
אחרי: הלוח מכיל את שניהם.

![לפני ואחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6769-real/compare_crop.png)

<details><summary>החלון המלא</summary>

לפני:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6769-real/before_selection.png)

אחרי:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/6769-real/after_selection.png)
</details>

## בדיקות
- בדיקה חדשה ב-`test/widgets/smart_text/selection_fill_text_test.dart`: שלוש פסקאות ממוספרות בגופן האמיתי עם ה-strut של הקורא, גרירה למטה ולמעלה. הבחירה צריכה לכלול את "7. אברבנאל ..." כולה ואת "8. כלי יקר". על upstream/dev שתי הבדיקות נכשלות, ועם התיקון הן עוברות.
- `flutter test -j 1` על test/widgets/smart_text, test/text_book, test/widgets/text, test/widgets/misc, app_selection_area_test, app_selection_area_share_test, pen_selection_gestures_test, ui_lint_test:
  - בענף: 4593 עוברות, 2 מדולגות, 1 נכשלת
  - בבסיס (upstream/dev 950b62382 עם הבדיקה החדשה): 4591 עוברות, 2 מדולגות, 3 נכשלות (שתי הבדיקות החדשות, ועוד אחת)
  - הכשל הנוסף זהה בענף ובבסיס ואינו קשור לשינוי: `page_shape_super_commentary_wait_test` "מפרש שמור שאינו ברשימה… אינו נתקע בטעינה אינסופית". הוא נכשל קבוע גם כשמריצים אותו לבד.
- `dart analyze` ו-`dart format` על הקבצים ששונו נקיים. `tool/ui_lint_cli.dart` בלי הפרות חדשות.

<!-- SUITE -->
