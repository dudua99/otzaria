READY
QA עצמאי לתוצאת ta9-13. ענף test/audit-attached-libraries-ta9-13, ראש 818023e50 (לא נוספו קומיטים).
כותרת PR: בדיקות attached_libraries: הסרת גרסה חלשה כפולה של בדיקת המשך בנייה
- ההסרה אומתה: מוטציה (resumeDecision מתעלם מטביעת האצבע) — בבסיס נכשלת רק :2105 המקבילה; הבדיקה שהוסרה עברה גם עם המוטציה (חלשה ממש).
- test/attached_libraries: בסיס 481/0 (~13), ענף 480/0 (~13) (בסיס 2db9730de).
- כיסוי: שורה אחת שונה (attached_update_downloader.dart:184, מסלול ביטול תלוי תזמון) — לא מכוסה גם בבסיס ב-3/3 הרצות חוזרות; לא קשורה.
- analyze/format נקיים; רק test/; אין תגיות issue; הקובץ לא ברשימת ה-PRים הפתוחים; merge-tree מול upstream/dev נקי.
