# #5950 [דיווח מהתוכנה] שו"ת מהר"ם לובלין
filed: 2026-11-24 by app/otzaria-bot | labels: from-app,suggestion,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 7.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

שם הספר בספריה מהרם לובלין.
הצעה: לשנות את שמו לשו"ת מהר"ם לובלין, או תשובות מהר"ם לובלין.

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/ec830322-0970-4624-9f85-4882a2d9ff23)

<!-- app-report: ec830322-0970-4624-9f85-4882a2d9ff23 -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## comments
### palmoni5 2026-11-24T18:56
@Y-PLONI 

### yom-chadash 2026-11-28T16:59
### בדיקה טכנית — `dev@48c441b8c`

**אבחון:** ב-HEAD כבר קיים שינוי כתיב של הספר6292 מ-מהרם לובלין ל-מהר״ם לובלין, אך בלי הקידומת שו״ת/תשובות שבבקשה. זהו שינוי מטא-נתונים קטן, לא שינוי תצוגה נקודתי ברשימת הספרים. שמות ספרים נשמרים גם בהפניות, ולכן החלפת הטקסט במקום אחד בלבד אינה מספיקה.

**דרך טיפול:** לתאם שם קנוני מאושר בספריית המקור לאותו bookId6292, ולשמור aliases לשני השמות הקודמים. לעדכן את officialBookTitleRenames ומסלולי הייבוא/חיפוש לפי מנגנון שינויי השמות הקיים. resolver הישן מאמת גם id וגם title, ולכן לאחר שינוי הכותרת צריך לעדכן את מפת המעבר יחד עם הנתונים. אין ליצור ספר חדש או לשנות id בגלל הוספת שו״ת.

**בדיקת רגרסיה / השלמת אימות:** איתור לפי מהרם/מהר״ם/שו״ת מהר״ם לובלין, פתיחת bookmark/טאב והיסטוריה ישנים, קישור נכנס ופרטי ספר. לוודא שספר אישי או מצורף באותו שם אינו ממופה בטעות לספר הרשמי.

**ראיות:**

- [official_book_title_renames.dart#L108-L118](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/official_book_title_renames.dart#L108-L118)
- [book_database_resolver.dart#L214-L236](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/book_database_resolver.dart#L214-L236)
- [library_provider_manager.dart#L140-L158](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/library_provider_manager.dart#L140-L158)

**רמת ודאות ומגבלות:** גבוהה לגבי המיפוי הנוכחי והסיכון ל-alias; אישור השם הקנוני הוא החלטת עורכי הספרייה. נקראו הדיווח והתגובה; לא שונה תוכן הספרייה ולא נבדק עדכון נתונים בפועל.

<!-- otzaria-issue-audit:2026-11-28:5950 -->

### Y-PLONI 2026-12-02T23:29
@Bshlomecha 

### Bshlomecha 2026-12-03T11:38
נכון.
שו"ת מהר"ם לובלין

### Y-PLONI 2026-12-03T12:03
@Bshlomecha 
אל תגיד ״נכון״: פתח pr בריפו של הספרים!

