# #5908 [דיווח מהתוכנה] טעות בצורת הדף על משנה ברורה
filed: 2026-11-23 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

במשנה ברורה/ ביאור הלכה עולה צורת הדף של השלחן ערוך.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/f340b792-b3c8-4c31-a77b-a3f55d0bce85)

<!-- app-report: f340b792-b3c8-4c31-a77b-a3f55d0bce85 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:57:
### בדיקה מעודכנת — זהויות הספרים נבדקו; נדרש לזהות את פעולת התצוגה

נבדקו [מסד v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), סכמות משנה ברורה וביאור הלכה ב־[ייצוא המדויק](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1), וקובצי המטא־דאטה של הבנייה. שלושת הספרים נפרדים:

| ספר | מזהה ב־v41 | בסיס מוצהר |
|---|---:|---|
| שולחן ערוך, אורח חיים | 382 | — |
| משנה ברורה | 3860 | 382 |
| ביאור הלכה | 3859 | 382 |

שתי סכמות המפרשים מצהירות על שו״ע כבסיס. הגנרטור [קורא את ההצהרה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L305-L319) ו[שומר את יחס הבסיס בטבלה נפרדת](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaDirectImporter.kt#L552-L580); הוא אינו מחליף כך את תוכן המפרש. כבקרת זהות, פסקת משנה ברורה א:א (`line.id=3005752`) וביאור הלכה א:א:א (`7443989`) הושוו למקור המדויק ונמצאו זהות בייט־לבייט. אלה בקרות נתונים, לא המיקום החסר בדיווח.

גם [קטלוג המהדורות הציבורי db-v10](https://github.com/Otzaria/otzar-HB_catalog/releases/tag/db-v10) נבדק: למשנה ברורה יש 20 מיפויים לכרכי משנה ברורה, ללא מזהה היברובוקס משותף עם 16 מיפויי שו״ע או״ח; לביאור הלכה אין מיפוי בטבלה הזאת. אין כאן מיפוי ציבורי שמחליף את שני המפרשים בשו״ע. הקטלוג אינו מזהה איזה PDF מקומי נפתח אצל המדווח.

**המסלול באפליקציה:** בבחירת פריסת הטקסט ״צורת הדף״, [האירוע משנה את מצב התצוגה באותו ספר](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/bloc/text_book_bloc.dart#L1355-L1379), ו[הטקסט המרכזי נקרא מאותו `state.content`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L1345-L1378). במעבר למהדורת PDF, [העמית המובנה נבחר לפי זהות הכותרת והמקור](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/library/models/library.dart#L173-L228); [מהדורת היברובוקס נפתרת לפי מזהה הספר הנוכחי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/library/services/parallel_editions_service.dart#L182-L230). יחס הפרשנות לשו״ע אינו הוראה להפוך אותו לספר הראשי במסלולים האלה.

**מה דרוש כדי להכריע:** צילום לפני הפעולה ואחריה, שם הכפתור שנלחץ והסימן/ס״ק; אם נפתח PDF — שם הקובץ או מזהה מהדורת היברובוקס. אין צורך לבקש שוב את כל מסד הספרייה. לאחר זיהוי הפעולה אפשר להשוות את `bookId` של הטאב לפני ואחרי, או את מזהה/נתיב ה־PDF שנבחר, ולהוסיף רגרסיה ששומרת על זהות משנה ברורה וביאור הלכה במהלך המעבר.

**רמת הוכחה:** זהויות המקור, המסד והקטלוג נבדקו בפועל; מסלולי הקריאה נבדקו בקוד HEAD. הבינארי המדווח והפעולה המדויקת לא שוחזרו, ולכן לא נקבע שהתקלה נפתרה ולא נבחר תיקון שרירותי למיפוי.

<!-- otzaria-issue-audit:2026-11-28:5908 -->

