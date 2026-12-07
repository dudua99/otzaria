# #6157 [דיווח מהתוכנה] תוכן הספר השתנה
filed: 2026-11-27 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 7.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

לפעמים מופיע הודעה שתוכן הספר השתנה ומומלץ לרענן את האינדקס אמנם לא ניתן לרענן אינדקס רק לספר מסוים ולאנדקס מחדש לוקח המון זמן [ובטרייה]

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26100) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/8b0c7c12-eb05-4236-93f9-bb58c4ce57d2)

<!-- app-report: 8b0c7c12-eb05-4236-93f9-bb58c4ce57d2 -->
<!-- app-labels: from-app, bug, platform:windows -->

## comments
### yom-chadash 2026-11-28T16:37
### אבחון קוד — תשתית קיימת והשלמה קטנה

נבדק מול `dev@48c441b`, לאחר קריאת הדיווח והתגובות.

**הממצא:** האזהרה נשלחת כאשר חתימת תוכן הספר אינה תואמת לאינדקס. ב-dev הנוכחי קיים כבר אינדוקס דיפרנציאלי: warnIfContentDrifted מקבל IndexingBloc ממסלול פתיחת התוצאה, מוסר DeferIndexing עם changedBooks:[book], והמאגר שומר את הספר הממתין. בפעולת 'עדכן', buildWorkList מסנן ספרים מאונדקסים שלא השתנו ומוסיף רק חסרים/שהשתנו. לכן אין צורך למחוק ולבנות מחדש את כל האינדקס בגלל ספר אחד. עדיין אין באזהרה פעולה מפורשת 'עדכן ספר זה', ולכן יש פער שימושיות קטן. ללא דוגמת ספר/חתימות לא ניתן לקבוע שהאזהרה עצמה שגויה.

**דרך טיפול:** להפנות ל'עדכן' ולא ל'איפוס'. אם מוסיפים פעולה ישירה באזהרה, להעביר בקשת RunIndexing תחומה לספר באמצעות books/changedBooks ומנגנון התור הקיים, בלי ClearIndex ובלי לשנות את הגדרת האינדוקס האוטומטי. הטקסט צריך לומר שהעדכון מחליף ספרים שהשתנו; ייתכנו גם ספרים ממתינים נוספים, ולכן אין להבטיח תמיד ספר יחיד בלבד. אם האזהרה חוזרת אחרי עדכון מוצלח, לאסוף זהות ספר, source revision ו-textHash ולבדוק את מקור הפער לפני שינוי ההשוואה.

**אימות ורגרסיה:** בדיקות קיימות שנקראו: index_freshness_warner_test למסירת changedBooks ומניעת כפילויות, indexing_bloc_test לאיחוד רענון ורשימת עבודה, indexing_repository_test להחלפת ספר מסוים. לרגרסיה: אינדקס עם A+B, שינוי A בלבד, פתיחת תוצאת A, 'עדכן', וידוא B לא נכתב מחדש ושהאזהרה נעלמת; לחזור עם אינדוקס אוטומטי כבוי, ביטול באמצע ופתיחה מחדש. הבדיקות האלו לא הורצו בביקורת.

**מגבלות:** גרסת הדיווח היא 0.9.98+99803 אך נבדק HEAD dev הנוכחי. לא הורצה מדידת זמן/סוללה ולא נגישו הקבצים המנהליים.

**ראיות:**
- [search_result_opener.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/search/utils/search_result_opener.dart#L142-L148)
- [index_freshness_warner.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/search/utils/index_freshness_warner.dart#L191-L235)
- [indexing_repository.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/indexing/repository/indexing_repository.dart#L630-L708)
- [library_settings_tab.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/settings/tabs/library_settings_tab.dart#L858-L884)
- [index_freshness_warner_test.dart](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/search/index_freshness_warner_test.dart#L101-L135)

<!-- otzaria-issue-audit:2026-11-28:6157 -->

### Y-PLONI 2026-11-28T23:19
לא סביר.
@palmoni5 ?

