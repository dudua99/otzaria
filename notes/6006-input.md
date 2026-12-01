# #6006 [דיווח מהתוכנה] חסר בספר שיטה מקובצת על כתובות
filed: 2026-11-24 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

חסר שם חלקים בין דף ח' לט' וקיימים בדפוסים 
אציין שכתוב שם במפורש בזה הלשון חסר כמו שני דפים (כנראה הכוונה לשני דפים של הדפוס)

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/042783d4-a06b-489e-aa7c-f872ad96d73b)

<!-- app-report: 042783d4-a06b-489e-aa7c-f872ad96d73b -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T16:54:
### אבחון מתוקן — החסר קיים כבר בגרסת המקור שיובאה

נבדקו צילום הדיווח, מסד הספרייה **v41**, הייצוא המדויק של Sefaria ששימש לבנייתו וקוד הייבוא והקריאה. כעת אפשר לקבוע שהטקסט שבצילום נשמר במסד כפי שהוא מופיע במקור. עדיין אין ראיה לכלל חילוץ מסוים שיצר את החסר בגרסת המקור.

#### מה נמצא בפועל

בספר `2818`, **שיטה מקובצת על כתובות**, שורת `7139393` באינדקס `322` מזוהה כ־**ח: ג**. היא כוללת את הנוסח המדויק **״כאן חסר כמו שתי דפים״**, בין סיום דברי הריטב״א על ברכת המזון ובין הקטע המתחיל בדברי שיטה ישנה על נאמנות לאוסרה עליו. מיד אחריה, באינדקס `323`, נמצאת כותרת דף ט.; באינדקס `324` מתחיל הקטע ״הא דאמרינן נאמן לאוסרה עליו״.

[נתוני הבנייה של v41](https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/build_provenance.json) מפנים ל־[SefariaExport 2026-11-26_17-15-45846886986-1](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1). בארכיון המדויק, בקובץ `json/Talmud/Bavli/Acharonim on Talmud/Shita Mekubetzet/Seder Nashim/Shita Mekubetzet on Ketubot/merged.json`, האיבר **`text[15][2]`** זהה לשורת החסר במסד **בייט לבייט**, כולל הודעת החסר ושני צדדיה. SHA-256 של שני הטקסטים: `0f4a550477bbcdd5c49e138518b4bc924f7c3de50dc39bf5fc521f3d7b517e72`.

נבדקו גם כל **27 הפסקאות** של ח: וט. במקור מול המסד: כולן קיימות ובאותו סדר. 26 זהות בייט לבייט; בפסקה אחת בט. יש רק קיצור הפניה מ־`[כתובות לו ב']` ל־`[לו ב']`, התואם את [כלל קיצור שם המסכת](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaSameTractateRefs.kt#L78-L99). הוא אינו קשור לפער המדווח.

הגנרטור [קורא את גרסת המקור שנבחרה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L202-L234), ומוסיף את [תוכן הפסקאות לשורות הספר](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1003-L1088). באפליקציה הורצה [שאילתת טווח השורות המקורית של הסכמה המפוצלת](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/migration/database/sql/LineQueries.sq#L26-L32), וה־BLOB פוענח עם מילון zstd של המסד. השורות והודעת החסר מוחזרות במלואן; [ה־worker מוסר את תוכנן לקורא](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/db_read_worker.dart#L135-L151).

#### מה אפשר להשלים, ומה טרם הוכח

נמצא מקור השוואה זמין: [ויקיטקסט, דף ח, גרסה קבועה 1055143](https://he.wikisource.org/w/index.php?oldid=1055143) ממשיך אחרי סוף הקטע המשותף בדיון על תירוץ ר׳ יוחנן וברכת הרחבה; [דף ט, גרסה 1055144](https://he.wikisource.org/w/index.php?oldid=1055144) כולל את תחילת הדיון בפתח פתוח, לפני המקום שבו הגרסה המיובאת מתחדשת. קטעים אלה אינם נמצאים במקום אחר בספר המיובא שנבדק. גם פסקת שיטה ישנה שאחרי הודעת החסר משויכת שם לט., בעוד שבמקור המיובא היא עדיין בתוך ח: ג.

זו ראיה לנוסח מלא יותר ולגבולות ההשוואה, **לא הוכחה שכלל חילוץ מסוים השמיט אותם**, ולא זיהוי של אותה מהדורת דפוס. מטא־נתוני הגרסה המיובאת נותנים רק `Shita Mekubetzet on Ketubot` ומקור `https://www.sefaria.org`; הם אינם מזהים דפוס או סריקה. לכן אין לייחס את החסר ל־OCR, לדילוג על דפי דפוס או ל־SeforimLibrary בלי ראיה נוספת.

#### דרך טיפול

לטפל **בנתוני הספר ובמהדורה שנבחרת לייבוא**: לאמת את ההשלמה מול נוסח מוסמך או דפוס מזוהה, לתעד את המקור ולתקן במעלה מקור Sefaria או בהשלמה מתועדת לפני בניית הספרייה. צריך לטפל גם בשיוך ח:/ט. ובגבולות הפסקאות, ולא רק למחוק את הודעת החסר. החלפת מספור מחייבת מיפוי של הקישורים והכתובות הקיימים, ושמירת זהות הטקסטים שלא השתנו; אין להעתיק נוסח נוסף לקוד התצוגה.

בדיקת הרגרסיה צריכה להשוות את סוף ח: ותחילת ט. לנוסח ההשלמה שנבחר, לוודא שכל קטע מופיע פעם אחת ותחת הדף הנכון, ולבדוק חיפוש, תוכן עניינים וקישורים לאחר בניית הספרייה ועדכונה. השוואת המקור למסד ושאילתת הקריאה כבר הורצו; **לא הורץ ממשק Flutter מלא ולא נערכה מהדורה מתוקנת**. הסיבה לכך שהגרסה ההיסטורית של Sefaria חסרה נשארה בלתי ידועה, אך מקום הטיפול בשרשרת זוהה ונמצא חומר ממשי להשוואה.

<!-- otzaria-issue-audit:2026-11-28:6006 -->

