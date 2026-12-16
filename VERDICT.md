READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-core-windowing-ta11-11 @ 985863015 (קומיט אחד על upstream/dev c9c41a09b; רק test/core/windowing/cross_window_tab_drag_test.dart, +14 שורות).
כותרת: בדיקות core/windowing: חיזוק בדיקות ביטול שחרור מעל חלון המקור
4 חיזוקים, 0 הסרות. כל המוטציות שוחזרו מול הקובץ הישן (מ-c9c41a09b) והחדש באותה ריצה:
- מחיקת `if (outcome.isSelf) return _hideSystemPreview();` (cross_window_tab_drag.dart:406): הישן עובר כולו; בחדש נכשלות :445, :504, :935 (3).
- `outcome.isSelf && outcome.moveLoop` בשורה 406: הישן עובר; בחדש נכשלת רק "שחרור OLE מעל חלון המקור מבוטל".
- מחיקת `if (target.isSelf) return _hidePreview();` (שורה 538): הישן עובר; בחדש נכשלת "שחרור מעל החלון עצמו אינו עושה דבר".
תיקון קטן ב-BODY.md: מיקום הקריאה תוקן ל-lib/navigation/view/tab_context_menu.dart:140 (היה 127-138 בלי נתיב).
בדיקות (Flutter 3.50.1, 30 הקבצים ב-test/core/windowing/ בלי תת-תיקיות, --coverage): בסיס c9c41a09b 270/2 דולגו/0 נכשלו; ענף 270/2/0. כיסוי: 0 שורות lib אבדו.
dart analyze + dart format נקיים; הקובץ לא ברשימת ה-PRs הפתוחים; אין תגי issue שהוסרו.
merge-tree מול upstream/dev הנוכחי נקי; 97 PRs פתוחים — אף אחד לא נוגע בקובץ.
