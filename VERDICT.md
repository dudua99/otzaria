READY
QA עצמאי לתוצאת ta4-1. ענף test/audit-calendar-helpers-ta4-1, ראש 5da4df062 (לא נוספו קומיטים).
כותרת PR: בדיקות tools/calendar/helpers: הסרת כפולות
- 3 הסרות + איחוד אחד נבדקו: כל בדיקה מקבילה קוראת את אותם מפתחות עם `!` ועם השוואות — חזקה יותר.
- 5 מוטציות (compute→null ל-alos90Zmanis, rt72Shavos, fastEnd22Minutes, sofKidushLevanaMoldos, tchilasKidushLevana3): בכל אחת בדיקה שנשארה בענף נכשלת.
- "מי משתמש": calculateDailyTimes ב-5 קבצי lib (calendar_cubit, calendar_print_helpers, zmanim_background, zmanim_helpers, calendar_times_panel) — נכון.
- תיקייה: בסיס 149/0, ענף 145/0 (Flutter 3.50.1). כיסוי lib/tools/calendar זהה (1063/1063).
- analyze/format נקיים; רק test/; אין תגיות issue בשורות שהוסרו; הקובץ לא ברשימת ה-PRים הפתוחים.
- merge-tree מול upstream/dev נקי (הענף מאחור 80 קומיטים, בלי התנגשות; lib/tools/calendar זהה).
- BODY.md עודכן: תוקן שם בדיקה מקבילה, נוספו הוכחת המוטציות והקבצים ב"מה השתנה".
