# #4900 [דיווח מהתוכנה] ציטוט עם המילה 'לעיל' שלא מסומן
filed: 2026-11-11 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

otzaria://open/book/1918?index=158&m=(%D7%9C%D7%A2%D7%99%D7%9C%20%D7%93%D7%A3%20%D7%97%3A
משום מה הוא לא נהפך לקישור.
שורה אחר כך כתוב לקמן וזה כן מקושר.
תודה רבה!

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/544cdcd5-8f6d-42fa-914c-38f7208ac2c0)

<!-- app-report: 544cdcd5-8f6d-42fa-914c-38f7208ac2c0 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-11T16:45:
@Y-PLONI

**dudua99** 2026-11-26T19:45:
**אבחון (LinkerToOtzaria `03cf86d`):** הכלל עצמו עובד. `untitled_relative_ref("(לעיל דף ח:)", …)` על שורת התוספות ביבמות יג: כבר מחזיר "Yevamot 8b, above". המראה מקום נופל בשלב שלפני הכלל: זיהוי הטווח על ידי מודל ה-NER, או שיוכו, כנראה בגלל `לכדר"ש` ו-`דב"ש` שקודמים לו באותה שורה. "לקמן" בשורה הבאה זוהה כרגיל.

כדי לאתר את הנקודה המדויקת צריך את פלט ה-NER של השורה הזו (book 1918, index 158). את הפלט הזה אפשר להפיק רק בהרצה על GPU. לכן לא הוכן תיקון.

**yom-chadash** 2026-11-28T20:16:
### נמצא חסר בעוגן, ונבדק בפועל שלב ה־NER והמסנן שאחריו

בדקתי את השורה המדויקת שבדיווח ואת השורה שאחריה ב[ספרייה v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), יחד עם [פלט LINKER המדויק ששימש בבנייה](https://github.com/Otzaria/LinkerToOtzaria/releases/tag/linker-release-sha256-3ee61f54e9a5717ff525edf77cc1d81521582e48db547a5b4046df022f10f6bf). החסר עדיין נמצא בנתונים אלה:

| פסקה בתוספות יבמות `1918` | נתון המקור והקישור |
|---|---|
| אינדקס 158, שורה`6993736`, יג: ג א | ״לעיל דף ח:״. קיים `REFERENCE 8050363` ליבמות ח: א, אך אין לו `link_anchor`, ואין בפלט LINKER שום רשומה לשורה 158. |
| אינדקס 159, שורה`6993737`, יג: ד א | ״לקמן דף צב:״. יש רשומת פלט ל־`Yevamot 92b`, ו־`LINKER 12718631` עם עוגן מקומי בטווח תווים גלויים 69–80. |

זו הבחנה בין קשר שמופיע ברשימת ההפניות לבין טווח מילים לחיץ. [הגנרטור יוצר `LINKER` ועוגן מתוך רשומת הפלט](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/GenerateLinkerLinks.kt#L370-L403); [הצרכן משתמש בטווחי העוגן](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/book_common/utils/link_anchor_markers.dart#L322-L333). קשר `REFERENCE` ללא טווח אינו מספק לו מקום שבו לצייר קישור. לכן אי־אפשר לתקן את הדוגמה רק בשינוי צבע/תצוגה באפליקציה.

**מקור וטרנספורמציה:** בשתי הפסקאות בקובץ `Tosafot on Yevamot/merged.json` ב[ייצוא המדויק](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1) מופיע גם שם המסכת: ״לעיל יבמות דף ח:״ ו״לקמן יבמות דף צב:״. [הגנרטור מסיר במכוון את שם המסכת העצמית](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaSameTractateRefs.kt#L79-L99), ומוסיף עיצוב לדיבור המתחיל. לאחר הסרת תגי העיצוב והטרנספורמציה הזו, שני הטקסטים שווים למקור. גם טביעות התוכן וההקשר של שתי השורות תואמות ל־`line-baseline` שפורסם עם הפלט; אין כאן השוואה של שני נוסחים שונים בלי לשים לב.

**בדיקת NER ממשית:** הורדתי את [שני המודלים שפורסמו ב־models-v1](https://github.com/Otzaria/LinkerToOtzaria/releases/tag/models-v1), ואימתתי SHA256 מול `EXPECTED_SHA256.txt` ומול fingerprint של v41 (`he_ref_ner=37ff5191562e8655`, `he_subref_ner=4480a8acec08bae0`). הרצתי אותם על CPU, עם spaCy 3.7.5, [הטוקנייזר הנעול](https://github.com/Sefaria/gpu-server/blob/d9da16119e9c0de64224d7b187cd999b2ead4bad/app/spacy_function_registry.py) ו[רצף הנרמול המקורי](https://github.com/Otzaria/LinkerToOtzaria/blob/234ba1f65391364d997784b04527b1c20b5b4835/src/precompute_ner.py#L181-L194) על שתי הפסקאות המלאות. התוצאה:

- שורה 158: **״לעיל דף ח:״ מזוהה כציטוט**, וחלקיו הם ״לעיל״ מסוג `לקמן-להלן` ו״דף ח:״ מסוג `מספר`.
- שורה 159: ״לקמן דף צב:״ מזוהה באותו מבנה; ״ושם״ מזוהה בנפרד.

לכן הבדיקה אינה תומכת בהשערה שראשי התיבות מנעו את זיהוי הציטוט. גם אין מגבלת GPU עקרונית לבדיקת המודלים האלה: [המימוש משתמש ב־`spacy.prefer_gpu()`](https://github.com/Sefaria/gpu-server/blob/d9da16119e9c0de64224d7b187cd999b2ead4bad/app/named_entity_recognizer.py#L62-L80). עם זאת, זו אינה חזרה על ריצת ה־GPU ההיסטורית. ה־baseline שומר רק boolean של קיום ישויות בשורה, ולא את טווחיהן; raw-NER handoff לא פורסם בריצת הבנייה המקומית הזו.

**נמצא נתיב פסילה קונקרטי אחרי הזיהוי:** [`relative_clause_is_clear`](https://github.com/Otzaria/LinkerToOtzaria/blob/234ba1f65391364d997784b04527b1c20b5b4835/src/link_books.py#L4417-L4520) בודק את ההקשר שלפני ההפניה. הרצתי את הפונקציה המקורית ואת `process_batch` על הטקסט האמיתי וגבולות ה־NER, עם מועמד נכון `Yevamot 8b` ומתאמי `Ref` ומילון כותרים מבוקרים. המסנן פוסל תחילה את `דב"ש` בשורה 4519 כראשי תיבות לא מוכרים; בבקרה שבה רק ביטוי זה נפתח ל״דבית שמאי״ הוא פוסל את `לכדר"ש`. פתיחת שניהם למילים מלאות מעבירה את אותו מועמד ומפיקה רשומה; שורת ״לקמן״ עוברת גם בלי שינוי. [ה־guard המיוחד לתוספות](https://github.com/Otzaria/LinkerToOtzaria/blob/234ba1f65391364d997784b04527b1c20b5b4835/src/link_books.py#L2193-L2213) מונע מהמועמד להמשיך כאשר הוכחת ההקשר נכשלת. זו בדיקת מסנן בתנאים מוגדרים, ולא טענה שהורץ מילון הכותרים או פתרון היעד המלא של Sefaria. הבקרה שבה פתחנו ראשי תיבות אינה הצעה לשנות את טקסט הספר.

**הצלבה נוספת מול מילון הבנייה בפועל:** נבדק גם [dump-v1 של ה־resolver](https://github.com/Otzaria/LinkerToOtzaria/releases/tag/dump-v1), ולא רק מתאם הבדיקה. ה־SHA256 המלא שלו הוא `5b2e63e17d4284754184f938cdbd7f10798e11e20cb46c286c3fe2e821a7081d`; מזהה תוכן רשימת ה־hashes, `44e55916743983b8`, תואם ל־fingerprint של v41. חולצו 6,595 רשומות index ו־3,366 רשומות `NonUniqueTerm`. בכל 4,687 הכינויים העבריים **אין מפתח שמתאים ל־`דב"ש` או ל־`לכדר"ש`**, גם לאחר הסרת התחיליות המותרת ב[פונקציה המקורית](https://github.com/Sefaria/Sefaria-Project/blob/59291d9f8754de0062711bc1cd49214b0e618fc5/sefaria/utils/hebrew.py#L668-L688). הרצתי גם את [אלגוריתם `get_continuations` המקורי](https://github.com/Sefaria/Sefaria-Project/blob/59291d9f8754de0062711bc1cd49214b0e618fc5/sefaria/model/linker/match_template.py#L165-L215) על קבוצת כל הכינויים ועוד 3,366 מפתחות `TermContext` שבונה המימוש: זו קבוצה שמכילה כל מפתח אפשרי בעץ הכותרים, ולכן היעדר התאמה גם בה מוכיח שאין התאמה לשני הכתיבים בעץ שנבנה מאותם מונחים. בקרת `התוספ'` כן מוצאת את מונח `tosafot`. כך תשובת ״לא מוכר״ לגבי שני ראשי התיבות אינה עוד הנחת נתונים של ה־stub. הבדיקה אינה בונה את כל צומתי ה־Ref או מוכיחה אילו מועמדים ה־resolver ההיסטורי סיפק; הגבול הזה נשאר בעינו.

**כיוון הטיפול:** לטפל בהבחנה בין ראשי תיבות תנאיים בהקשר גמרא לבין ייחוס לספר/מפרש אחר, בתוך הוכחת ההקשר. אין לבטל באופן גורף את מסנן ראשי התיבות או להניח שכל `ב"ש` בכל ספר הוא בית שמאי: אותו כתיב עשוי להיות שם חיבור. יש לשמר את הבקרות של ״כתב רש״י״, ״עיין בש״ך״, מחבר לא מוכר, ״פירשתי לעיל״ וציטוט ממסכת אחרת. לפני קיבוע התיקון צריך להריץ את שתי הפסקאות עם פלט המועמדים של ה־resolver המלא, כדי לוודא שאין חסם נוסף; זיהוי ה־NER לבדו אינו מספיק לאישור כל הצינור.

לאחר מכן יש לחדש את פלט הקישורים של הספר ולייבא אותו בבניית הספרייה, עם אימות ה־hash, יעד ח: והעוגן המקומי. הוספת שורת DB ידנית לא מתקנת את המקור, ומיחזור artifact ישן ישאיר את החסר. **רגרסיה:** שתי הפסקאות המקוריות במלואן, שני ראשי התיבות בנפרד וביחד, הכיווניות ביחס ליבמות יג:, יעד בעל טקסט, בקרות הייחוס השליליות, ולבסוף artifact→`link_anchor`→לחיצה בקורא. לא הופעל GUI ולא שוחזרה התקנת Windows הישנה. בחיפוש לפי #4900 לא נמצא PR חופף ישיר.

<!-- otzaria-issue-audit:2026-11-28:4900 -->

