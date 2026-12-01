# #6005 [דיווח מהתוכנה] בספר שו"ת מהריט חסר חלק ב' אבן העזר
filed: 2026-11-24 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

חלק ב' מחובר לד' חלקי השו"ע וישנם רק ג' חלקים חסר את אבן העזר

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/2c1a219c-8d10-444f-80c4-9dfec7d74e5c)

<!-- app-report: 2c1a219c-8d10-444f-80c4-9dfec7d74e5c -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:53:
### אבחון מתוקן — חלק אבן העזר ריק כבר במקור המדויק שממנו הופקה הספרייה

הבדיקה הושלמה מול **מסד v41 וקובץ הייצוא ששימש בפועל לבנייתו**. אין כאן עוד הסתמכות על API ספריא הנוכחי בלבד.

**שרשרת המקור:** [SeforimLibrary v41-20261126162443](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), סכמת מסד 7; [נתוני הבנייה](https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/build_provenance.json) מזהים את [SefariaExport 2026-11-26_17-15-45846886986-1](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1) ואת גנרטור `adb91b287dc6085d702819ff9a20d14d6da666bc`. הורדות המקור והמסד אומתו מול ה-SHA-256 של השחרור.

#### הממצא בכל שלב

1. **בסכמת המקור** `schemas/Teshuvot_Maharit.json` יש צומת `II → Even HaEzer` שכותרתו אבן העזר.
2. **בטקסט המקור** `json/Responsa/Acharonim/Teshuvot Maharit/merged.json`, הערך `text["II"]["Even HaEzer"]` הוא **`[]`**. אין שם פסקאות עבריות לייבא. קובץ זה מציין את המהדורה `Teshuvot Maharit, Lemberg 1861` במטא-נתוני המקור; אין להסיק מרישום המהדורה בלבד שכל תוכנה הוקלד.
3. **בגנרטור**, [`isTriviallyEmpty`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaImportJson.kt#L16-L22) מזהה מערך ריק. [יצירת הספר מסמנת כותרת של צומת ריק להשמטה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L748-L774), ולאחר מכן [מסירה את השורות והכותרות שסומנו וממפה מחדש את האינדקסים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L912-L940). לכן הכותרת הריקה אינה מגיעה ל-TOC המופץ.
4. **במסד שפורסם**, ספר `5790` — שו״ת מהרי״ט — מכיל 2,530 שורות. חלק ב מתחיל באינדקס `1228`; תתי-החלקים הם אורח חיים (`1229`), יורה דעה (`1265`) וחושן משפט (`1634`). אין כותרת אבן העזר ואין שורת `heRef` של אבן העזר.

**מסקנה:** זהו חוסר תוכן בקלט הספרייה שנבדק, עם הסרת כותרת ריקה בהתאם לקוד הגנרטור. לא נמצאה כאן פסקת אבן העזר תקינה שנעלמה בתצוגת אוצריא או הושמטה בייבוא.

#### דרך הטיפול

להשלים את **טקסט חלק ב, אבן העזר במקור התוכן** לאחר אימות מול מהדורה מזוהה, עם מפת סימנים ופסקאות, ולייבא מחדש דרך הגנרטור. אפשר לתקן במקור ספריא שממנו מופק הייצוא או בשכבת תיקון תוכן מתועדת של הספרייה; השינוי צריך להישמר בבניות הבאות. הוספת כותרת ריקה בממשק לא תשלים את החלק.

בבדיקת הרגרסיה יש לוודא שהצומת כולל טקסט ממשי, שהסימן הראשון והאחרון נפתחים במקום הנכון, ושחיפוש והפניות אליהם עובדים. יש להשוות את מזהי השורות והקישורים בחלקים הקיימים לפני/אחרי ההשלמה: הכנסת חלק לפני חושן משפט משנה אינדקסי תצוגה, אך אינה צריכה לשבור סימניות וקישורים קיימים. כלל ההשמטה של צמתים ריקים אמיתיים צריך להישאר תקין.

**רמת הוכחה:** גבוהה למקום שבו החלק חסר בשרשרת v41. נבדקו הקלט המדויק, הגנרטור והתוצר. לא הושלמה הגהה מול צילום מהדורת למברג, לא נוסף טקסט ולא הורץ build מתוקן או ממשק Flutter.

<!-- otzaria-issue-audit:2026-11-28:6005 -->

