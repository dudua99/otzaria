READY
QA בלתי תלוי ל-ta10-3 (notes/testaudit.md סעיף 4), ללא קומיטים נוספים.
ענף: test/audit-tabs-models-ta10-3 ראש 501aa98a8 (מעל upstream/dev 85421b55e)
כותרת PR: בדיקות tabs/models: איחוד בדיקת clone כפולה של ToolTab
שורת REMOVE/איחוד: כל טענות הבדיקה שהוסרה נשמרו — identical ו-isPinned עברו לבדיקה המאוחדת, isA<ToolTab> מכוסה ע"י ה-cast, toolId נבדק בערך מפורש ב-tab_clone_independence_test.dart (ToolTab).
3 מוטציות ב-ToolTab.clone (isPinned, toolId, return this) — כולן נכשלות בחבילה שנשארה.
עמודת "מי משתמש": ToolTab.clone בשורה 144 נכון; נקרא דרך OpenedTab.from (tabs_bloc, combined_tab) ו-workspace_bloc._cloneTabs — אומת ב-git grep.
בדיקות: שני הקבצים 35/0 בענף מול 36/0 בבסיס; test/tabs כולו 974/0 בענף מול 975/0 בבסיס.
רק test/ שונה; הקובץ לא ב-notes/testaudit-openprs.txt; לא היו תגיות issue בבדיקה שהוסרה. analyze/format נקיים; merge-tree נקי.
הערה קלה: הוסרה גם ההערה על GlobalObjectKey כפול ב-workspace_bloc; הרציונל קיים בבדיקת tab_clone_independence. אין החלטות פתוחות; אין צורך בבדיקה חזותית.
