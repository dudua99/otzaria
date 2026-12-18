## מה היה שבור
בוחרים טקסט בספר ופותחים את האיתור, מהכפתור בסרגל או מקיצור המקשים. הבחירה נעלמת מיד, וגם אחרי סגירת האיתור היא כבר לא שם.

## הסיבה
דיאלוג האיתור מעביר את הפוקוס לשדה החיפוש שלו. אזור הבחירה בספר (`SelectableRegion`) מנקה את הבחירה כשהוא מאבד פוקוס.
כך היה מאז שהאיתור נפתח כדיאלוג עם שדה ממוקד (2a82cd9a0). זו לא רגרסיה של commit מסוים: הבחירה מעולם לא נשמרה כאן.
המנגנון ששומר את הבחירה כשעמוד העיון מוסתר נוסף ב-2af8ee62b (#6946), אבל רק למעבר בין מסכים (למשל להגדרות וחזרה). פתיחת האיתור לא עוברת דרכו.

## התיקון
`_handleFindRefOpen` ב-`main_window_screen.dart` משתמש עכשיו באותו מנגנון של #6946, בלי מנגנון חדש:
- לפני פתיחת הדיאלוג: `rememberSelectionBeforePageHide()`. אזור הבחירה הממוקד לא מנקה את הבחירה כשהוא מאבד פוקוס.
- אחרי סגירת הדיאלוג: `restoreSelectionAfterPageShow(activePane)`. הפוקוס חוזר לאזור הבחירה, וההעתקה (Ctrl+C) עובדת על אותה בחירה.

7 שורות בקובץ אחד. אין הגדרה חדשה ואין שינוי חזותי מלבד הבחירה שנשארת.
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

הבדיקה נכשלת על dev (הבחירה ריקה ברגע שהאיתור נפתח) ועוברת על הענף.

הרצה עם `flutter test -j 1` על 48 קבצי בדיקה שמייבאים את main_window_screen.dart, reading_screen.dart או find_ref_dialog.dart, וגם על כל test/find_ref:
- הענף: 1912 עברו, 6 דולגו, 0 נכשלו.
- dev: 1911 עברו, 6 דולגו, 1 נכשל (הבדיקה החדשה בלבד).

`dart analyze` ו-`dart format --set-exit-if-changed` נקיים על הקבצים שנגעתי בהם. `dart tool/ui_lint_cli.dart --check`: אין הפרות חדשות.

<!-- SUITE -->

## להחלטת המתחזקים
- למלא את שדה האיתור מהטקסט הנבחר? הדיווח לא מבקש את זה, ולכן לא מימשתי.
- PDF וצורת הדף לא נבדקו בנפרד. הם משתמשים באותו `KeepSelectionOnWindowBlurFocusNode` (#5925), ולכן התיקון חל גם עליהם דרך אותו מנגנון.

Refs #7786
