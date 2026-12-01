# #4948 [דיווח מהתוכנה] חיפוש חכם לא מתעדכן
filed: 2026-11-12 by OtzariaBot | labels: bug,search,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

כמה פעמים ניסיתי לעדכן חיפוש חכם וכתב לי שהקובץ פגום, גם אחרי שניסיתי להוריד שוב.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99802 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e)

<!-- app-report: bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-16T19:35:
נבדק מחדש מול `dev@4855ef9`. **נשאר פתוח — אין עדיין סיבה מאומתת לכשל החוזר או תיקון שמוכח עבורו.**

**קיים:** אימות גודל ו־SHA-256 בהורדה, תיקון קובצי מודל שנפסלו ומסלול הורדה מחדש לסט פגום. עם זאת, [מיפוי הכשלים](https://github.com/Otzaria/otzaria/blob/4855ef92798866f5e967f7fe1a61fa97781f3b4d/lib/semantic_search/repository/semantic_search_repository.dart#L1796-L1813) וההודעות מבחינים בין הורדה פגומה, נתונים בלתי תואמים ורכיב מודל פגום; התיאור „הקובץ פגום” אינו מספיק לבחירה ביניהם.

**חסר לאבחון:** נוסח ההודעה המלא, שלב/קובץ הכשל, גרסת הספרייה/המודל, אופן העדכון ולוג הכשל. [#4916](https://github.com/Otzaria/otzaria/pull/4916) מוסיף רישום מפורט של כשלי הכנת הנתונים, אך עדיין פתוח; הוא מספק אבחון ואינו הוכחה לתיקון המקרה.

אין בסיס לסגור ככפול של דיווח על רכיב הרצה חסר בלי לזהות אותו כשל. לא הורדו כאן נתוני המדווח ולא שוחזרה ההתקנה.

<!-- otzaria-search-triage:2026-11-16:4948 -->

**otzaria-bot** 2026-11-21T16:32:
**נשלח מייל למדווח**

נושא: שאלה על הדיווח — #4948

> שלום, ותודה על הדיווח!
> כדי שנוכל להבין מה קורה בעדכון החיפוש החכם, נשמח לכמה פרטים:
> 1. מה בדיוק כתוב בהודעה שמופיעה? למשל: "הקובץ שהורד פגום", "נתוני החיפוש החכם פגומים או אינם תואמים לגרסה זו" או "רכיב החיפוש חסר או פגום". צילום מסך של ההודעה יעזור מאוד.
> 2. מתי ההודעה מופיעה: מיד כשמתחילים, אחרי שההורדה מגיעה לסוף, או בשלב "מתקין את נתוני החיפוש"?
> 3. איך ניסית לעדכן: בלחיצה בתוך התוכנה, או בעזרת קבצים שהוכנו מראש (למשל דרך "עדכוני אוצריא")? והאם זה עדיין קורה בגרסה האחרונה של התוכנה?
> תודה רבה!

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e)

<!-- app-report-contact: bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e -->

**otzaria-bot** 2026-11-22T12:10:
**תשובת המדווח במייל**

> אני מעדכן עם תוכנה אופליין (לאחר שקיבל עדכון ממחשב שיש בו אינטרנט)
> הוא מראה התקנה ואח"כ כותב שהצליח, וכשאני נכנס לאוצריא הוא מראה כמו בתמונה
> אם לוחצים על "נסה שוב" הוא מראה שצריך להוריד שוב את הקבצים
> יצויין שעד עדכון מסויים (לא זוכר איזו גירסה) החיפוש היה עובד טוב (כרגע יש
> לי גירסה 39 וזה לא עובד)

[image]

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e)

<!-- app-report-reply: bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e -->

**otzaria-bot** 2026-11-26T12:02:
**תשובת המדווח במייל**

> איפוס של האינדקס פתר את הבעיה

[הדוח המלא (למפתחים)](https://otzaria.org/library/admin/app-reports/bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e)

<!-- app-report-reply: bec7daf8-fd2d-4c24-8489-49dcb6bcfd0e -->

**YMP112** 2026-11-26T18:46:
@palmoni5 המדווח כתב שאיפוס האינדקס פתר את הבעיה. לסגור?

**palmoni5** 2026-11-26T18:47:
עדיין צריך לבדוק למה זה קרה. אם אין שום מידע - ניתן לסגור

**yom-chadash** 2026-11-28T20:08:
### עדכון לפי צילום המדווח ותוצאת האיפוס

[בתשובה המאוחרת](https://github.com/Otzaria/otzaria/issues/4948#issuecomment-7078926514) התברר שמדובר בהתקנה דרך ״עדכוני אוצריא״ במחשב לא מקוון, עם ספרייה 39. [הצילום עצמו](https://otzaria.org/api/app-reports/images/2Z1pRgL7To_ZOOo8mmeoYKVi9GrQybMv) מציג **״מצב לא מקוון פעיל״**, ולא הודעת SHA שגוי או קובץ פגום. לכן הוא מוכיח שניסיון ההמשך נחסם במצב לא מקוון; הוא אינו מזהה את הכשל המקורי שתואר בכותרת. בהמשך [המדווח אישר שאיפוס האינדקס פתר את הבעיה](https://github.com/Otzaria/otzaria/issues/4948#issuecomment-7191490239). זו התאוששות מדווחת, אך עדיין לא זוהתה הסיבה שבגללה נדרש האיפוס.

בדקתי את המסלול בפועל ב־`dev@48c441b8c`: [״נסה שוב״](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/view/semantic_mode_panel.dart#L232-L243) מפעיל [בקשת הורדה בחלון החיפוש](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/search/view/search_dialog.dart#L1504-L1510), שעוברת ב[־Bloc](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/bloc/semantic_search_bloc.dart#L35-L40) אל [`enableAndDownload`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_search_repository.dart#L327-L340). אין כאן ניסיון לשאילתה בלבד. בתהליך ההכנה יש כמה נקודות שמחזירות `offline`: [כשאין קלט מוכן מקומי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_search_repository.dart#L1304-L1315), [כשלא נמצא קובץ מקומי תואם במקום הורדה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_staged_import.dart#L81-L102) או [כשאין מניפסט מוכן המתאים לגרסה ולמועמד המבוקשים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_staged_import.dart#L112-L129). קובץ מוכן נבדק [בגודל וב־SHA לפני אימוצו](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_staged_import.dart#L274-L305). כך אפשר לקבל הודעת offline גם אחרי שכלי העדכון סיים את עבודתו, אך בלי המניפסט והקלט מאותה התקנה אין ראיה איזו נקודה הופעלה במקרה הזה.

גם האיפוס אינו מוכיח שנפגם קובץ המודל: [איפוס האינדקס סוגר את מופע המנוע, מסיר את תיקיות האינדקס ופותח מופע חדש](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/tantivy_data_provider.dart#L716-L741), ו[החיפוש הסמנטי משתמש במנוע של אותו provider](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/engine/onnx_semantic_engine_adapter.dart#L14-L35). זה מסביר מדוע האיפוס משנה יותר מגודל האינדקס, אך אינו מאבחן בדיעבד אם הכשל היה בפתיחת האינדקס, במצב המנוע או בנכסים המותקנים. לא נבחרה כאן אחת מהאפשרויות כסיבת שורש ללא ראיה.

פרט נוסף שהתעדכן מאז האבחון הקודם: [#4916 מוזג ב־17 בנובמבר](https://github.com/Otzaria/otzaria/pull/4916). הוא מוסיף מידע על שלב הכשל, רכיב ההרצה והווקטורים; [פרטי גרסה/משפחה/מצב לא מקוון נאספים בקוד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/repository/semantic_search_repository.dart#L390-L410). עם זאת, [offline עצמו מסווג כמצב משתמש ואינו נרשם כתקלה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/semantic_search/services/semantic_data_failure_log.dart#L18-L40), ולכן היעדר רשומת כשל עבורו אינו מאמת את שלמות הנתונים.

**המשך נכון:** אין צורך לחזור על האיפוס שכבר הצליח. אם התקלה חוזרת, המידע המינימלי המכריע הוא השגיאה הראשונה לפני ״נסה שוב״, שלב הכשל והלוג מאותה הפעלה, גרסת האפליקציה וכלי העדכון, ושם/גרסת המניפסט שהוכן במחשב המחובר. לאחר מכן יש לתקן את הנקודה המזוהה — התאמת חבילת האופליין או התאוששות המנוע — ולוודא שאותה חבילה נפתחת בלי איפוס מלא. אין צורך לבקש מחדש את כל מסד הספרייה.

**גבולות ורגרסיה:** נקראו הצילום, כל התשובות והמסלולים הנוכחיים, וכן [בדיקת המקור להתקנה מקלט מוכן ללא רשת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/test/semantic_search/semantic_staged_import_test.dart#L410-L430); היא לא הורצה בסבב הזה. אין בידינו חבילת האופליין ההיסטורית או לוג מלפני האיפוס, ולא הורץ הבינארי המדווח. בבדיקה לאחר תיקון יש להפריד חבילה מקומית תואמת, חבילה חסרה/לא תואמת וכשל פתיחת אינדקס, ולוודא שלא מציגים את כולם כ״קובץ פגום״. אין כאן הוכחת תיקון סיבתי לכל הדיווח, אלא אימות ההתאוששות שעליה נמסר ותיחום מדויק של מה שנותר לא ידוע.

<!-- otzaria-issue-audit:2026-11-28:4948 -->

