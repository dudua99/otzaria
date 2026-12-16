READY
בדיקה עצמאית (QA) של test/audit-tabs-models-ta10-17, ראש 4bdaf79cc (לא נוספו קומיטים).
כותרת PR: בדיקות tabs/models: הסרת שלוש בדיקות כפולות של טאב חיפוש
שלוש ההסרות נבדקו מול הבדיקות המקבילות (נקראו במלואן) ושלוש המוטציות הורצו מחדש על test/tabs/models עם הקובץ מהענף:
- distanceJson is int → false: 4 בדיקות שנשארו נכשלות (כולל המקבילה searching_tab_json_config_test.dart:82).
- SearchMode.values[...] → defaultConfig.searchMode: 2 נכשלות (המקבילה + 'fromJson מצמצם מרחק מקורב ישן').
- ValueNotifier(title) → "x": 3 נכשלות (ה-BODY אמר 4 — תוקן ל-3 בתיקייה הזו).
גם הטענה על queryController שהייתה בבדיקה הראשונה מכוסה ('כותרת מפורשת ושאילתה שונה נשמרות...').
test/tabs/models: בסיס 7ebeda0f2 281/0/0, ענף 278/0/0 (הפרש 3 = ההסרות).
כיסוי: 5916 שורות בבסיס וגם בענף, אין שורה שאבדה (ה-BODY אמר 5943 בענף — תוקן).
analyze/format נקיים; רק test/; אין תגי issue בשורות שהוסרו; הקובץ אינו ברשימת ה-PRs הפתוחים; מיזוג נקי עם upstream/dev.
"who uses" נבדק: SearchingTab.fromJson נקרא מ-tab.dart:136.
