# #5038 [דיווח מהתוכנה] החיפוש - אינדקס לא עובד לי,
filed: 2026-11-13 by OtzariaBot | labels: bug,search,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

הוא כותב לי האינדקס לא מעודכן, ואז אני לוחץ על עדכן והוא כותב לי שזה מושהה ושאני יפעיל מחדש, הפעלתי מחדש את התוכנה כמה פעמים וזה חוזר על עצמו,

### שלבים לשחזור

לא זוכר משהו מיוחד

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/16b8791e-0e98-4060-bfd3-188bb4072df5)

<!-- app-report: 16b8791e-0e98-4060-bfd3-188bb4072df5 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-16T19:39:
**עדכון אבחון — נבדק מול `dev@4855ef9`:** ההודעה בצילום היא כישלון בפתיחת אינדקס החיפוש. הקוד [תופס את השגיאה המקורית ועובר לאינדקס זמני](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/data/data_providers/tantivy_data_provider.dart#L472-L485); לאחר מכן [האינדוקס מושהה במכוון](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/indexing/repository/indexing_repository.dart#L363-L378) כדי שלא לבנות מחדש את הספרייה בתוך אינדקס זמני שייעלם.

לכן הפעלה מחדש לבדה לא צפויה לפתור בעיה שנשארת בנתיב האינדקס או בקבציו. ב־#4783 מוזג שיפור אבחון: [השגיאה המקורית, המחסנית ונתיב האינדקס נרשמים תחת `Search Index Open Failure` בקובץ `errors.txt`](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/data/data_providers/tantivy_data_provider.dart#L507-L525). זה מאפשר להבחין בין בעיית הרשאות/גישה, נעילת קבצים, תקלה בקובצי האינדקס או סיבה אחרת; הוא אינו מתקן כשלעצמו את הסיבה לכישלון.

נשאר פתוח. להמשך נדרש הקטע הזה מהלוג בגרסה הכוללת את השיפור, עם פרטים אישיים מוסרים, וכן ציון אם נתיב האינדקס מקומי, חיצוני או מסונכרן. לאחר זיהוי החריגה צריך לתקן את הסיבה ולאמת פתיחה תקינה של האינדקס והתאוששות האינדוקס גם אחרי הפעלה מחדש.

הצילום המשלים ב־#5043 מראה כשל הרשאת כתיבה בזמן עדכון הספרייה. יש לבדוק אם קיימת סיבה סביבתית משותפת, אך אלה שני מסלולים שונים ואין כרגע הוכחה לכפילות.

<!-- otzaria-search-triage:2026-11-16:5038 -->

