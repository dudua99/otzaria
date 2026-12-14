READY
QA עצמאי לתוצאת ta9-7. ענף test/audit-data-providers-ta9-7, ראש 375764fb1 (לא נוספו קומיטים).
כותרת PR: בדיקות data_providers: הסרת בדיקה כפולה בתור פעולות הספרים האישיים
- ההסרה אומתה: הבדיקה המקבילה (:47) מריצה את אותו מסלול כשל ובודקת busyCount==0 (חזק יותר).
- 2 מוטציות (הפחתה רק בהצלחה; isBusy >= 0) — בכל אחת בדיקה שנשארה נכשלת.
- "מי משתמש": מופע יחיד DatabaseLibraryProvider.operationQueue; קוראים ב-grid_items.dart — הושלם ב-BODY.
- test/data_providers: בסיס 621/0 (~2), ענף 620/0 (~2). כיסוי זהה (10165/10165).
- analyze/format נקיים; רק test/; אין תגיות issue; הקובץ לא ברשימת ה-PRים הפתוחים; merge-tree מול upstream/dev נקי.
