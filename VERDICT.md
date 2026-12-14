READY
QA עצמאי לתוצאת ta7-3. ענף test/audit-bookmarks-ta7-3, ראש 3fe74f2de (לא נוספו קומיטים).
כותרת PR: בדיקות bookmarks: חיזוק createdAt ואיחוד בדיקות removeBookmark
- חיזוק createdAt: מוטציה createdAt=epoch — הישנה עוברת (52/52), החדשה נכשלת. אומת.
- איחוד removeBookmark: מוטציות return false / הסרה שלא מוחקת — הבדיקה שנשארה נכשלת. אומת.
- "מי משתמש": removeBookmark ← bookmark_screen.dart:508; addBookmark 12 קריאות ב-lib. נכון.
- test/bookmarks: בסיס הענף 120/0 (~1), ענף 119/0 (~1). מול dev הנוכחי ממוזג: 117 → 116, 0 כשלים.
- ta7-1 (אותו קובץ) כבר מוזג ל-dev (8a8e6f1f9); merge-tree של הענף מול upstream/dev נקי — לא נדרש מיזוג.
- כיסוי lib/bookmarks זהה (774/774; bookmark_bloc.dart 154 — ב-BODY של היוצר נכתב 110, תוקן).
- analyze/format נקיים; רק test/; אין תגיות issue בשורות שהוסרו; הקובץ לא ברשימת ה-PRים הפתוחים.
- BODY.md עודכן: הוסר אזכור פנימי, נוספו הוכחת המוטציות והספירות אחרי מיזוג.
