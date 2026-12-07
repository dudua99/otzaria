# #6129 [דיווח מהתוכנה] נפח האינדקס במחשב
filed: 2026-11-27 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 7.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

תיקיית האינדקס תופסת הרבה מאוד מקום במחשב,
בפרט כשמוסיפים תיקיית ספרים אישיים,
אם אפשר להקטין את הנפח שלה, ואם לא, לעדכן את המשתמשים שהוספת ספר כרוכה בתוספת נפח מרובה ממש

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/21e48d71-c455-450f-b10c-a5e1499feac5)

<!-- app-report: 21e48d71-c455-450f-b10c-a5e1499feac5 -->
<!-- app-labels: from-app, bug, platform:windows -->

## comments
### palmoni5 2026-11-27T11:00
א"א לצמצם. חיווי בהגדרה של אינדוקס גם על ספרים אישיים זה רעיון

### yom-chadash 2026-11-28T16:48
### בדיקה טכנית — `dev@48c441b8c`

**אבחון:** הוספת ספרים אישיים מגדילה את קבוצת הספרים שהמנוע מאנדקס, בהתאם ל־IndexUpdateMode. ההגדרה כל הספרים אינה מסבירה כיום את עלות האחסון. קיימים כבר מחיקת entries שאינם נדרשים ו־optimize; לכן אין בסיס לקבוע שכל נפח גדול הוא דליפה, או שאין אפשרות לצמצם כלל. הדיווח חסר גודל, פירוט קבצים וסוגי הספרים, ולכן אי אפשר לייחס את הנפח ל־postings, נתוני PDF, עותקים ישנים או קבצי עבודה זמניים.

**דרך טיפול:** את השיפור הקטן אפשר לבצע מיד: להוסיף בתיאור כל הספרים ובצירוף תיקייה הסבר שהחיפוש בספרים האישיים צורך אחסון נוסף, עם הפניה לאפשרות בלי ספרים אישיים. לא להציג יחס ניפוח מומצא. את חשד הביצועים יש למדוד: נפח האינדקס לפני הוספה, אחרי commit/optimize ולאחר הסרה, ומספר/סוג/נפח מקורות. לשייך כל תיקייה לבעליה לפני ניקוי; אין למחוק קבצי segment חיים ידנית. אם entries הוסרו אך נפח נשאר, לבדוק מדיניות compact ומיזוגים, לא להניח שהמחיקה שחררה מיד דיסק.

**בדיקת רגרסיה / השלמת אימות:** אותו אוסף ספרים ובנייה נקייה: להשוות גודל לפני/אחרי/אחרי הסרה, לוודא שהוספה חוזרת אינה מכפילה מסמכים; all מול libraryOnly; PDF מול טקסט. לחיווי: הגדרות, שפה, RTL וטקסט מוגדל. דוגמת נפח והקבצים הגדולים נדרשת כדי לאבחן חריגה ספציפית.

**ראיות:**

- [library_settings_tab.dart#L674-L699](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/settings/tabs/library_settings_tab.dart#L674-L699)
- [index_update_mode.dart#L1-L31](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/indexing/models/index_update_mode.dart#L1-L31)
- [indexing_repository.dart#L2660-L2686](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/indexing/repository/indexing_repository.dart#L2660-L2686)
- [indexing_repository.dart#L2761-L2769](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/indexing/repository/indexing_repository.dart#L2761-L2769)

**רמת ודאות ומגבלות:** גבוהה לגבי חסרון החיווי; גורם נפח חריג לא הוכח. נקראו הגוף והתגובה הקיימת, והקוד. לא נמדד אינדקס המשתמש ולא הורצה בניית קורפוס; אין כאן הבטחה להפחתה כמותית.

<!-- otzaria-issue-audit:2026-11-28:6129 -->

