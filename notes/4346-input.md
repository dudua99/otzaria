# #4346 [דיווח מהתוכנה] search in pdfs
filed: 2026-11-05 by OtzariaBot | labels: search,from-app,suggestion,platform:windows,PDF | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

can you make it that when you search in the search option, their should be an option to search all the pdfs from hebrew books along with otzarias seforim, thank you so much for all you do!

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/8c50b3b6-b2f1-4bb3-9f47-5897cf5b90e6)

<!-- app-report: 8c50b3b6-b2f1-4bb3-9f47-5897cf5b90e6 -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## Comments
**Y-PLONI** 2026-11-16T08:55:
לא הבנתי את הבעיה.
אתה רוצה לחפש **רק** בODF? מה הטעם?

**palmoni5** 2026-11-16T11:30:
@Y-PLONI 
שלח לו דרך האתר

**palmoni5** 2026-11-16T19:39:
**עדכון אבחון — נבדק מול `dev@4855ef9`:** קיימת כבר תשתית לשילוב תוצאות ממקור חיצוני בחיפוש הראשי: [שירות ספקי החיפוש](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/plugins/services/plugin_external_search_service.dart#L85-L140) מגדיר שהפנייה ל־HebrewBooks נעשית בידי תוסף, ו[מסך התוצאות](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/search/view/tantivy_search_results.dart#L787-L816) יכול להציג באותה רשימה את תוצאות הספרייה ואת תוצאות הספק. הצגת המקור החיצוני תלויה בכך ש[ספק מתאים רשום ונבחר](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/search/view/external_search_results_section.dart#L224-L238).

עם זאת, עצם קיום התשתית אינו מאמת שקיים אצל המשתמש תוסף מותקן ופעיל שמחפש בכל המאגר המבוקש. גם הגדרת תיקיית HebrewBooks מקומית מוסיפה ספרים ל[קטלוג ולחיפוש לפי שם](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/data/repository/data_repository.dart#L236-L250); היא כשלעצמה אינה הוכחה שכל הקבצים נכנסים למסלול אינדוקס התוכן של הספרייה.

חסר להשלים תרחיש אחד ברור: חיפוש בכלל המאגר המקוון באמצעות ספק פעיל, או חיפוש בטקסט של קובצי PDF שהורדו ונכללים בספרייה המקומית. עבור התרחיש המבוקש נדרשים ספק או נתיב אינדוקס עובד ובדיקה של שאילתה שמחזירה יחד תוצאות משני המקורות, כולל פתיחת התוצאה בעמוד המתאים. עד לאימות הזה אין בסיס לסגירה כבעיה שנפתרה.

<!-- otzaria-search-triage:2026-11-16:4346 -->

