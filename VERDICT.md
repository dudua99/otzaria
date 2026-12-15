READY
QA בלתי תלוי ל-ta11-9 (לפי סעיף 4 של notes/testaudit.md). לא נוספו קומיטים.
ענף: test/audit-core-ta11-9 @ b8ce6e656 (2 קומיטים מעל upstream/dev 8e7cad385, ‏merge-tree מול dev העדכני 1b20b6096 נקי).
כותרת PR: בדיקות core: הסרת כפולות ב-window_listener_close_test וב-window_listener_secondary_close_test
הסרה 1 מאומתת: הלולאה היא של PreCloseRegistry.runAll, והבדיקה המקבילה ב-pre_close_registry_test.dart:86 שקולה. מוטציית break נתפסת בסוויטה שנשארה.
הסרה 2 מאומתת: אותו מסלול (_TwoWindowsOpener, 2 חלונות). ההצהרות שלה הן תת-קבוצה של "ריבוי תצוגות…". מוטציית slot=null נתפסת ב-2 בדיקות שנשארו.
עמודות "מי משתמש היום" והבדיקה המקבילה נכונות (window_listener.dart:423/425/516).
test/core כולו על dev העדכני: בסיס 1497/10 דילוג/2 כשל; ענף 1495/10/2 (הפרש 2 = ההסרות). 2 הכשלים זהים בשני הצדדים: app_paths, ‏chmod כ-root, סביבתי.
רק test/ שונה. אין קבצים מרשימת ה-PRים הפתוחים, ואין תגיות issue שהוסרו. analyze ו-format נקיים. אין קונפליקט עם PR פתוח.
אין החלטה פתוחה. בדיקה ויזואלית לא רלוונטית.
