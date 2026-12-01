# #6078 [דיווח מהתוכנה] צורת הדף לא עובד בכל המפרשים
filed: 2026-11-26 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

כשהגדרתי צורת הדף לשולחן ערוך ובחרתי במגן אברהם ובט"ז, אז לאחר כמה דקות הט"ז הפסיק להיות מקושר לשולחן ערוך ולא זז יחד איתו, ורק אחר שהורדתי אותו והחזרתי בחזרה הוא חזר לעבוד. ככה נהיה לי כבר כמה פעמים

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/10dbdcec-b77f-4713-adb0-526c207e436d)

<!-- app-report: 10dbdcec-b77f-4713-adb0-526c207e436d -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:47:
### בדיקה מעודכנת — קשרי מגן אברהם וט״ז קיימים; העצירה מחייבת מיקום ורצף

נבדקו [מסד v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443) וסכמות המקור המדויקות. בחלק אורח חיים, שולחן ערוך הוא `bookId=382`, מגן אברהם `3839`, וטורי זהב `3843`. שתי סכמות המפרשים מצהירות על שו״ע כבסיס, ו[הגנרטור שומר את ההצהרה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaDirectImporter.kt#L552-L580) ב־`book_base_text`.

במסד נמצאו **7,017 קשרי `COMMENTARY` משו״ע למגן אברהם**, המכסים 3,230 שורות מקור שונות, ו־**3,231 קשרים כאלה לט״ז**, המכסים 2,238 שורות מקור. אלו נתוני הספרים המופצים, ללא טענה שכל קשר בהם נכון או שזהו הטווח שבו נעצר הטור אצל המדווח. המסד זמין; אין צורך לבקש עותק נוסף רק כדי לבדוק קיום קשרים.

במסלול התצוגה [מסוננים הקשרים לכל מפרש](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L2299-L2318), ונבנה לו אינדקס סנכרון נפרד. [הסנכרון בפועל](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L2878-L2949) משתמש בשורה שנבחרה או בשורת העוגן הנראית, בודק שהבקר מחובר, ומעדכן את יעד הסנכרון האחרון. יצירת טור מחדש מפעילה [סנכרון התחלתי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/page_shape_screen.dart#L2849-L2876); לכן התאוששות לאחר הסרה והוספה אינה מזהה לבדה איזו חוליה נעצרה.

**המידע המינימלי החסר:** הסימן/סעיף בשו״ע ובט״ז בזמן העצירה, ורצף קצר שמגיע אליה — כולל בחירת טקסט או גלילה ידנית בטור, אם נעשו. בזמן שחזור יש לתעד את שורת הראשי, יעד הקישור שחושב, `lastSyncedIndex` ו־`isAttached`. אלה יאפשרו להשוות את קלט הסנכרון לקשרים האמיתיים באותו מקום ולהוסיף רגרסיה שבה הט״ז ממשיך לעקוב אחרי מעבר היעד, בלי לפגוע בגלילה ידנית.

**מגבלה:** נבדקו הנתונים והמסלול הסטטי, אך לא שוחזרה עצירה בזמן ריצה. אין כאן אבחון סופי של סיבת העצירה או טענה שתיקון טעינה ראשונית פותר את הדיווח הזה.

<!-- otzaria-issue-audit:2026-11-28:6078 -->

