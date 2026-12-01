# #6107 [דיווח מהתוכנה] ספריה, מפרשים מקושרים פעמיים באותו פרק
filed: 2026-11-26 by app/otzaria-bot | labels: from-app,suggestion,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

ראיתי שכשיש במפרשי המשניות פירוש על משנה מסוייימת, וזה קשור למשנה נוספת באותו הפרק, הטקסט מופיע במפרשים גם במשנה השניה שהוא לא נכתב עליה במקור. זה מבלבל, עדיף בכזה מצב שיופיע בקישורים ולא במפרשים, אם טכנית זה אפשרי.
תודה רבה
נ.ב. נתקלתי בזה כעת בבועז על משניות טהרות פ"ו שהקטע על מ"א מופיע גם במשנה ז'. זכור לי שבעבר ראיתי את זה גם בתוי"ט.

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/444e10b6-737f-4b2c-af8c-5d79f3eefcb7)

<!-- app-report: 444e10b6-737f-4b2c-af8c-5d79f3eefcb7 -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:45:
### אבחון מתוקן — סיווג שגוי בגנרטור הספרייה, הוכח בנתוני v41

התגובה עודכנה לאחר בדיקת **מסד הספרייה שפורסם, קובץ המקור המדויק וקוד הגנרטור ששימש לייצורו**. האבחון הקודם נעצר מוקדם מדי בחוסר מסד; כעת נקודת השיבוש זוהתה.

**שרשרת המקור שנבדקה:** [SeforimLibrary v41-20261126162443](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), סכמת מסד 7; [נתוני הבנייה](https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/build_provenance.json) מפנים ל-[SefariaExport 2026-11-26_17-15-45846886986-1](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1) ולגנרטור `adb91b287dc6085d702819ff9a20d14d6da666bc`. שני הארכיונים הורדו ואומתו מול SHA-256 של השחרור.

#### היכן הקשר משתבש

בארכיון הייצוא המדויק, בקובץ `links/links4.csv`, נמצאים שני הקשרים הבאים. מספרי השורות כוללים את שורת הכותרת:

| שורת CSV | פסקת הבועז | משנה | סוג במקור | סוג במסד v41 |
|---|---|---|---|---|
| 5364 | `Boaz on Mishnah Tahorot 6:1` | `Mishnah Tahorot 6:1` | `commentary` | `COMMENTARY`, קישור `8345247` |
| 5367 | אותה פסקה | `Mishnah Tahorot 6:7` | ריק | **`COMMENTARY`**, קישור `8345294` |

במסד שתי הרשומות מפנות לאותה שורת בועז: ספר `1315`, שורה `6388462`, אינדקס `84`. המקורות במשנה הם `6199919` ו-`6199925`. בטקסט הבועז שנפרס מהמסד נמצאת ההפניה **״כלקמן מ״ז״**; הקשר למשנה ז הוא הפניה מתוך הפירוש על משנה א.

הייבוא [שולח סוג ריק אל `inferBlankConnectionType`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinksImporter.kt#L525-L549). הסכמה מצהירה שבועז תלוי במשנה, ולכן ההיסק הבסיסי הוא `COMMENTARY`. [בדיקת המבנה משווה כאן רק את המספר הראשון — הפרק](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinksImporter.kt#L1415-L1456). בשני הצדדים זהו פרק 6, ולכן ההפניה הצדדית מקודמת בטעות לפירוש. משם האפליקציה מנתבת אותה למפרשים בהתאם לסוג שנשמר. נתוני המקור, התוצאה והענף בקוד תואמים זה לזה.

#### דרך הטיפול

לתקן ב-**SeforimLibrary, בשלב סיווג הקשרים**, ולהפיק את הספרייה מחדש. תיקון תחום שאפשר לבסס כבר עכשיו הוא כלל הפניה מאומת לצמד הזה ב-`inferBlankConnectionType`, בדומה ל-[חריגי ההפניה המאומתים שכבר קיימים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaLinksImporter.kt#L1381-L1392), עם fixture מן הייצוא. כך התיקון שורד בנייה חדשה ואינו עריכת רשומת SQL חד-פעמית.

לפתרון רחב יותר יש לשמר את סוג הקשר המקורי ולבסס את ״בית הפירוש״ על קישורי פירוש מפורשים או על מיפוי מבני אמין, כולל טווחים. שוויון הפרק לבדו אינו מספיק; גם אי-שוויון המספר השני אינו מספיק. באותו מקור, **בועז ו:ב ובועז ו:ג הם פירושים אמיתיים על משנה ו:א** (שורות CSV 5369 ו-5371), ומספר הבועז אינו מספר המשנה. אין להפוך אוטומטית את כל הקשרים הריקים להפניות, ואין להסיר פירוש רק מפני שהוא מופיע ביותר ממשנה אחת.

#### רגרסיה נדרשת

- מקור ו:א נשאר `COMMENTARY`; ההפניה לו:ז הופכת `REFERENCE` ומופיעה בקישורים.
- בועז ו:ב/ו:ג נשארים במפרשי משנה ו:א; הקשר ליכין נשמר.
- פירוש אמיתי על כמה משניות או טווח נשאר פירוש בכל המקומות; קשרים ריקים שאכן משלימים שיוך פירוש תקין אינם נפגעים.
- הבדיקה מפעילה את הגנרטור על שורות הייצוא והסכמה האמיתיות, ובודקת את התוצר ואת הניתוב למפרשים/קישורים.

**רמת הוכחה:** גבוהה לגבי הסיבה בדוגמה המדווחת. נבדקו הנתונים בפועל וקוד הייצור; לא הורץ כאן build מלא של הגנרטור או ממשק Flutter, ולא יושם תיקון.

<!-- otzaria-issue-audit:2026-11-28:6107 -->

