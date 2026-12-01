# #3468 [דיווח מהתוכנה] שינוי שם מחבר
filed: 2026-10-28 by OtzariaBot | labels: from-app,suggestion,platform:windows | assigned: dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

לכאו' צ"ל רבי משה זקן מאזוז

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/c4d43b89-5003-4a91-a9ec-3218d70cb09f)

<!-- app-report: c4d43b89-5003-4a91-a9ec-3218d70cb09f -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## Comments
**mmichaelush** 2026-11-02T08:27:
@Bshlomecha

**Y-PLONI** 2026-11-03T16:00:
**אבחון:** בקומיט `5fecad2` ובמסד [v36 מ־1.11.2026](https://github.com/Otzaria/SeforimLibrary/releases/tag/v36-20261101064231), מדובר באחידות שם המחבר של „פני המלך”: רשומת הספר 7201 מקושרת למחבר 2263, „רבי זקן משה מאגו'ז”. [שירות הפרטים](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/services/book_details_service.dart#L35-L46) מעביר את שם המחבר מהמסד, ו[הדיאלוג](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/book_common/view/book_source_dialog.dart#L284-L293) מציגו ללא שינוי סדר המילים. [קטלוג הספרייה הלאומית](https://www.nli.org.il/he/books/NNL_ALEPH990019847980205171/NLI) מזהה אותו כמשה זקן מאזוז, לצד התעתיק „זקן משה מאג'וז” בכותר המקור.

**דרך פעולה:** לאחד את השם ל„רבי משה זקן מאזוז” במטא־דאטה שמזינה את הספר ממקור `National-LibraryToOtzaria`, ולהפיץ בעדכון הספרייה. הממצא מצביע על נתוני שם, ללא ראיה לערבוב מחברים.

**אימות:** בוצעו שאילתות SQL בקריאה בלבד; התוכנה לא הורצה. לאחר העדכון לבדוק את „אודות הספר” ואת איתור הספר לפי שם המחבר.

<!-- otzaria-issue-audit:2026-11-03:3468 -->

**Bshlomecha** 2026-11-11T14:07:
מסכים לאחד ל"רבי משה זקן מאזוז". שנות החיים במסד (1851–1915) תואמות למאזוז בקטלוג HebrewBooks. אבקש לוודא ברשומת הספרייה הלאומית ש"פני המלך" אכן שלו.

**dudua99** 2026-11-21T16:27:
תיקון בנתוני הספרייה: Otzaria/otzaria-library#1481. שם המחבר של «פני המלך» תוקן ל«רבי משה זקן מאזוז». הבנייה המלאה של seforim.db והדלתא מול v38 אומתו, ושום דבר אחר במסד לא משתנה.

