# #4529 [דיווח מהתוכנה] חסר ברמב"ן חולין nדף ק עד סוף המסכת
filed: 2026-11-08 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

חסרים דפים

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26300) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/abef3950-bd94-4fb9-86db-149b5b93b5fb)

<!-- app-report: abef3950-bd94-4fb9-86db-149b5b93b5fb -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T21:03:
<!-- otzaria-issue-audit:2026-11-28:4529 -->
### אומת: הטקסט המיובא עצמו מסתיים בצט ע״ב

בדקתי את **חידושי רמב״ן על חולין, ספר `1988`**, ב[ספריית v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443). יש בו **331 פסקאות תוכן**, הפרוסות על 151 עמודי גמרא שאינם ריקים. הפסקה האחרונה היא `6953718`, אינדקס `483`, בחולין צט ע״ב, ד״ה ״שאני ציר דזיעא בעלמא הוא״. כותרת צט ע״ב נמצאת באינדקס 482; אין במסד תוכן או כותרות לדף ק ואילך.

המקור שנבדק הוא [הייצוא המדויק ששימש לבניית v41](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1):

`json/Talmud/Bavli/Rishonim on Talmud/Chiddushei Ramban/Seder Kodashim/Chiddushei Ramban on Chullin/merged.json`

הקובץ מציין את המהדורה **Chiddushei HaRamban, Jerusalem 1928-29**. מערך הטקסט מסתיים באיבר 198, שהוא צט ע״ב, ומכיל בדיוק אותן 331 פסקאות. **כל 331 הפסקאות הושוו למסד ונמצאו זהות בייט־לבייט, לפי סדרן.** אין קטע מן הדף ק שהיה בקובץ הזה ונעלם בזמן הייבוא. גם [API ספריא עבור ק ע״א](https://www.sefaria.org/api/texts/Chiddushei_Ramban_on_Chullin.100a?context=0) מחזיר כעת טקסט עברי ריק.

**ההבחנה מול הסכמה:** הסכמה אמנם מציינת אורך 283 ברמת הדף, אבל זהו מידע מבני שאינו מוסיף תוכן למערך בן 198 האיברים. [הגנרטור עובר על מערך הטקסט בפועל](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1159-L1175) ומייצר [כתובות וכותרות מתוך האיברים הלא־ריקים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1219-L1242); אין לו טקסט להפיק אחרי צט ע״ב. [הקורא באפליקציה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/repository/text_book_repository.dart#L153-L186) מקבל את [מספר השורות הקיים](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L1735-L1743) וקורא [טווחי שורות מאותו ספר](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L1780-L1787). הגדלת הטווח, תוכן העניינים או מספר העמודים בלבד לא תשלים את החידושים החסרים.

בדקתי גם את [פרק ז של הטקסט הציבורי בוויקיטקסט](https://he.wikisource.org/wiki/חידושי_הרמב%22ן_על_הש%22ס/חולין/פרק_ז): אף הוא מסתיים בצט ע״ב, והעמוד הנפרד לפרק ח אינו קיים שם בבדיקה הנוכחית. לכן אין להשתמש בו כאילו הוא כבר מקור מלא להמשך. השוואה זו אינה מוכיחה שהוא המקור ההיסטורי שממנו נוצר ייצוא ספריא.

**הטיפול הנכון:** להשלים את המשך הטקסט במקור הספרייה, מול מהדורה מזוהה וצילום/טקסט שנבדק, לשמר את מיפוי דף–עמוד–דיבור, ואז להפיק מחדש את הספר, תוכן העניינים והקישורים. יש לאמת את גבול צט ע״ב/ק ע״א ואת סוף החיבור במהדורה שנבחרה. אין לשנות את 331 הפסקאות הקיימות או להעביר מספרי שורות בקישורים בלי מפת התאמה. עד להשלמה אפשר להבהיר בתיאור הספר שהנוסח הזמין מסתיים בצט ע״ב.

**רגרסיה:** כל 331 הפסקאות הקיימות נשמרות; הקטע האחרון בצט ע״ב אינו מוכפל; דף ק והמשך החיבור מופיעים רק כשיש להם תוכן מקור מאומת; פתיחה מתוכן העניינים וממפרשי חולין מובילה ליעד הנכון; והחיפוש והקישורים מחודשים יחד עם גרסת הנתונים. כדאי לשמור בדיקת כיסוי מול רשימת העמודים במהדורה, כדי שפער בין אורך הסכמה לבין סוף הטקסט יהיה גלוי בבנייה.

**גבול ההוכחה:** החסר לפני שלב הייבוא ושלמות ייבוא הקלט הקיים הוכחו. לא הורץ GUI, לא נסרקה כאן מהדורת ירושלים במלואה, ולא הוכח מדוע המקור הדיגיטלי נעצר בצט ע״ב. זו בעיית תוכן שעדיין קיימת ב־v41; אין ראיה שתיקון במנוע התצוגה יחזיר את הדפים. לא נמצא PR ישיר ל־#4529 באפליקציה או בגנרטור.

