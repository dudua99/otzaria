# #3454 [דיווח מהתוכנה] בעיה באינדקס
filed: 2026-10-28 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

המערכת הודיעה על שגיאה  מצורף היומן

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99802 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/c7672c46-4a0e-4c3d-bf4d-c880c5991ec7)

<!-- app-report: c7672c46-4a0e-4c3d-bf4d-c880c5991ec7 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**Y-PLONI** 2026-11-03T15:57:
**אבחון:** בבדיקת `dev@5fecad2` הסיבה עדיין לא ניתנת לקביעה: היומן אינו גלוי בדיון, והקישור לדוח מפנה להתחברות. אומת במסלול `IndexingRepository` → `IndexingBloc` שהריצה יכולה להסתיים עם כשלי ספרים. [נוסח ההתראה](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/core/messages/library_messages.dart#L55-L61) מבחין בין ספר שלא אונדקס לעמודי PDF שנשמטו; עצם ההודעה אינה מוכיחה שכל האינדקס פגום.

**דרך פעולה:** מפתח בעל גישה לדוח צריך לחלץ את נוסח ההתראה ואת מקטע `Indexing failures` או החריגה סביב זמן הדיווח, כולל `Kind`, `Book`, `Error` ו־`Stack`, בהשחרת נתיבים אישיים. [כותב היומן](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/indexing/services/indexing_failure_reporter.dart#L50-L91) שומר את הפרטים הנדרשים להבחנה בין כשל בקובץ לכשל כתיבה במנוע. רק לאחר מכן ניתן לבחור תיקון ממוקד.

**אימות:** לשחזר באותו ספר ובאותה פעולה בגרסה עדכנית, ולהוסיף בדיקה לחריגה שתזוהה. זו בדיקת קוד בלבד; התקלה לא שוחזרה ובדיקות לא הורצו.

<!-- otzaria-issue-audit:2026-11-03:3454 -->

