## מה היה שבור
בוחרים טקסט בספר ופותחים את האיתור, מהכפתור בסרגל, מקיצור המקשים (Ctrl+O) או מהסיור המודרך. הבחירה נעלמת מיד, וגם אחרי סגירת האיתור היא כבר לא שם.

## הסיבה
דיאלוג האיתור מעביר את הפוקוס לשדה החיפוש שלו. אזור הבחירה בספר (`SelectableRegion`) מנקה את הבחירה כשהוא מאבד פוקוס.
זו לא רגרסיה של commit מסוים: הבחירה מעולם לא נשמרה כאן (כך מאז תחילת ההיסטוריה, 2a82cd9a0).
המנגנון ששומר את הבחירה כשעמוד העיון מוסתר נוסף ב-2af8ee62b (#6946), אבל רק למעבר בין מסכים (למשל להגדרות וחזרה). פתיחת האיתור לא עברה דרכו.

## התיקון
`_handleFindRefOpen` ב-`main_window_screen.dart` משתמש באותו מנגנון של #6946, בלי מנגנון חדש:
- לפני פתיחת הדיאלוג: `rememberSelectionBeforePageHide()`. אזור הבחירה הממוקד לא מנקה את הבחירה כשהוא מאבד פוקוס.
- אחרי סגירת הדיאלוג: `restoreSelectionAfterPageShow(activePane)`. הפוקוס חוזר לאזור הבחירה, וההעתקה (Ctrl+C) עובדת על אותה בחירה.
- השחזור נעשה רק אם הפתיחה הזו שמרה בחירה (`rememberSelectionBeforePageHide` מחזירה עכשיו `bool`). בלי זה, איתור שנפתח ונסגר במסך הספרייה היה "צורך" את הבחירה שנשמרה במעבר לספרייה (#6946) ומוחק אותה, ובחזרה לעיון היא כבר לא הייתה. ב-dev הבחירה נשמרת בתרחיש הזה, ולכן גם כאן.

כל הדרכים לפתוח את האיתור עוברות דרך `_handleFindRefOpen` (סרגל, קיצור מקשים, סיור, קישור חיצוני), ולכן כולן מכוסות.
צורת הדף משתמשת באותו `KeepSelectionOnWindowBlurFocusNode` (`simple_text_viewer.dart`), ולכן התיקון חל גם עליה. ב-PDF הבחירה לא תלויה בפוקוס: pdfrx לא מנקה בחירה באובדן פוקוס, ו-`onFocusChange` ב-`pdf_book_screen.dart` רק מבטל פעולה ממתינה על הבחירה (`_pdfTextSelectionActions.cancel`). לכן PDF לא מושפע מהבאג.

אין הגדרה חדשה ואין שינוי חזותי מלבד הבחירה שנשארת.
שדה האיתור **לא** מתמלא מהבחירה. זו אפשרות נפרדת (ראו "להחלטת המתחזקים").

## צילומים מהאפליקציה
בניית Linux אמיתית על Xvfb (1920x1080, DPR 1), ספרייה v41, ממשק בעברית. "לפני" = upstream/dev 1ac6201a7, "אחרי" = הענף.
בספר בראשית בוחרים בגרירת עכבר 68 תווים מהפסוק הראשון, פותחים את האיתור מהסרגל וסוגרים ב-Esc.

| | לפני (dev) | אחרי |
|---|---|---|
| בחירה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/before_selected.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/after_selected.png) |
| האיתור פתוח | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/before_findref_open.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/after_findref_open.png) |
| אחרי סגירה | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/before_findref_closed.png) | ![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/after_findref_closed.png) |

השוואה של אזור הפסוק אחרי הסגירה (למעלה dev, למטה התיקון):
![](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7786-real/compare_findref_closed.png)

אורך הבחירה מהיומן של הבדיקה: לפני 68 → 0 (פתוח) → 0 (סגור). אחרי 68 → 68 → 68.

## בדיקות
בדיקה חדשה: `test/navigation/find_ref_selection_keep_test.dart` (issue #7786). היא עוברת דרך MainWindowScreen האמיתי ובודקת:
- הבחירה נשארת כשהאיתור פתוח.
- אחרי Esc הבחירה נשארת, הפוקוס חוזר לאזור הבחירה, ו-Ctrl+C מעתיק את אותו טקסט.
- פתיחת תוצאה בטאב אחר: הבחירה נשארת, ובחזרה לטאב המקורי היא שם עם הפוקוס.
- מעבר לספרייה, פתיחת האיתור וסגירתו שם, וחזרה לעיון: הבחירה עדיין שם עם הפוקוס.

הבדיקה נכשלת על dev (הבחירה ריקה ברגע שהאיתור נפתח). הבדיקה של תרחיש הספרייה נכשלת גם על הגרסה הקודמת של התיקון (08d1a6745). על הענף הכל עובר.
נבדקו גם, בבדיקות זמניות: פתיחה בקיצור Ctrl+O, ותוצאה שנפתחת בטאב אחר אחרי שהשחזור כבר רץ. שתיהן נכשלות על dev ועוברות על הענף.

הרצה עם `flutter test -j 1` על 154 קבצי בדיקה: כל מה שמייבא את main_window_screen.dart, reading_screen.dart או keep_selection_focus_node.dart, כל test/navigation וכל test/find_ref:
- הענף: 2378 עברו, 6 דולגו, 1 נכשל.
- dev: 2377 עברו, 6 דולגו, 2 נכשלו (הבדיקה החדשה, ואותה בדיקה שנכשלת גם בענף).

הבדיקה שנכשלת בשניהם היא `navigation_repository_test.dart` "מסד שאינו קריא נחשב ספרייה ריקה". הסביבה רצה כ-root, ו-root קורא גם קובץ בלי הרשאות קריאה. זה לא קשור לשינוי.

`dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart run tool/ui_lint_cli.dart --check`: אין הפרות חדשות. baseline.json לא השתנה.
אין קונפליקט מול dev, ואין קונפליקט חדש מול ה-PRs הפתוחים שנוגעים באותם קבצים (#7074, #7417, #7698, #7792).

<!-- SUITE -->

## להחלטת המתחזקים
- למלא את שדה האיתור מהטקסט הנבחר? הדיווח לא מבקש את זה, ולכן לא מימשתי.

Refs #7786
