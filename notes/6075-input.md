# #6075 [דיווח מהתוכנה] שולחן ערוך מקושר לטור לא באותו סימן
filed: 2026-11-26 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

בגירסת הספריה האחרונה התווסף סימני שולחן ערוך בתוך הטור, דבר מאוד מבורך.
משום מה לא תמיד הסימן מקביל בשתיהם, אפשר לראות בתמונה שבסימן ע"ו משום מה זה שולח לסימן ס"ט בשו"ע.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/042f4c66-0006-4fe6-85a0-070650d2a3ad)

<!-- app-report: 042f4c66-0006-4fe6-85a0-070650d2a3ad -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-26T11:35:
כמדומה שדווח כבר

**yom-chadash** 2026-11-28T16:48:
## אבחון מעודכן: שוחזר מול נתוני ההפצה והקוד

המעבר מטור **חושן משפט עו** לשולחן ערוך **סט** נוצר כבר בתוצר הלינקר שממנו נבנה מסד הספרייה. בדקתי את טקסט המקור, את קובץ הקישורים ששימש בפועל לבנייה, את רשומות המסד ואת פונקציות הצריכה באפליקציה. אין כאן צורך במסד פרטי של המדווח כדי להוכיח את התקלה.

### היכן נוצר הקישור השגוי

`SefariaTurSeifMarkers` מוסיף לטור את המחרוזת `<b>[סעיף א]</b>` לפי `tur_seifim.tsv`. הוא מחזיר HTML בלבד: הסמן אינו נושא יעד סמנטי לשולחן ערוך ואינו יוצר בעצמו `link` או `link_anchor`. ראו [הוספת הסמן](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaTurSeifMarkers.kt#L37-L67) ואת [מיפוי חו״מ עו](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/resources/tur_seifim.tsv#L8504-L8506).

אותו HTML מגיע ללינקר האוטומטי. ההחרגה הקיימת ב-[LinkerInputView](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/common/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/common/linker/LinkerInputView.kt#L91-L127) מסירה מספור פתיחה כגון `(א) `; היא אינה מסירה את `[סעיף א]` שהתווסף בתוך הטקסט.

בקובץ **`artifacts/Sefaria/טור.jsonl`, שורה 392**, מתוך תוצר הלינקר ששימש לבניית הספרייה, נמצאה הרשומה:

```json
{"book_key":{"canonical_he_title":"טור","source_name":"Sefaria"},"line_index":3747,"line_index_base":0,"start":5,"end":11,"source_hash":"74d387900ac6909d","target_ref":"Shulchan Arukh, Choshen Mishpat 69:1"}
```

זהו קלט אמיתי מההפצה. `source_hash` תואם בדיוק לטקסט טור עו א לאחר הסרת ארבעת התווים `(א) `, כפי שקובע חוזה הקלט. הטווח `[5,11)` בטקסט זה הוא **`סעיף א`** בתוך הסמן שנוסף. כלומר, הלינקר הפך תווית חלוקה שנוצרה בתהליך הייבוא לציטוט, ופלט עבורה כתובת **69:1**. הכתובת השגויה כבר מפורשת בקובץ, לפני פתרון מזהי השורות במסד.

ההתאמה לתהליך הבנייה נבדקה מול [provenance של v40](https://github.com/Otzaria/SeforimLibrary/releases/download/v40-20261123094345/build_provenance.json) ו-[provenance של v41](https://github.com/Otzaria/SeforimLibrary/releases/download/v41-20261126162443/build_provenance.json), ואומתו גיבובי קובצי התוצר:

| הפצה | תוצר הלינקר | SHA-256 של הארכיון |
|---|---|---|
| v40 | [payload](https://github.com/Otzaria/LinkerToOtzaria/releases/download/linker-release-sha256-66b96d351eaaa7afd34781f41a937bf39d82aa1356b5af2ef6f5cd1f59bd1256/linker_links.zst) | `1dae85a8a32d713991da57c68f179ec23f47ef0cbf0f9ad9daf89368cafbb956` |
| v41 | [payload](https://github.com/Otzaria/LinkerToOtzaria/releases/download/linker-release-sha256-3ee61f54e9a5717ff525edf77cc1d81521582e48db547a5b4046df022f10f6bf/linker_links.zst) | `11a3d570841e5235cba9802dbc4f665fddcf11ce5e8f38112e79ae863968de6f` |

קובץ הטור בתוך שני הארכיונים זהה בייט לבייט, SHA-256: `9283e594ee81bfc78a262da4f299d8e37c88045dfb2196c9a65b5eecff089bbe`. לכן השגיאה נמצאת גם בתוצר v40 שקדם לדיווח, ולא רק בהפצה מאוחרת שבדקנו היום.

### מה קורה במסד ובאפליקציה

במסד v41 מתקבלת השרשרת הבאה:

| שלב | הערך שנבדק |
|---|---|
| שורת המקור | `bookId=380`, `lineId=256242`, `lineIndex=3747`, `טור, חושן משפט, עו, א` |
| קישור | `link.id=13738038`, סוג `LINKER` |
| עוגן המקור | `side=0`, `charStart=6`, `charEnd=12` — האותיות `סעיף א` במרחב התווים הגלויים של השורה השמורה |
| יעד הקישור | `bookId=385`, `targetLineId=6340886`, `lineIndex=742`, `שולחן ערוך, חושן משפט, סט, א` |
| היעד הנכון שקיים באותו מסד | `lineId=6341018`, `lineIndex=888`, `שולחן ערוך, חושן משפט, עו, א` |

[GenerateLinkerLinks](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/GenerateLinkerLinks.kt#L333-L351) פותר את `target_ref` ובודק את זהות שורת היעד; לאחר מכן הוא [יוצר את הקישור וממיר את אופסטי המקור לתווים גלויים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/GenerateLinkerLinks.kt#L375-L403). במקרה הזה הוא שומר בנאמנות את היעד השגוי שהלינקר סיפק. אין ראיה להמרה שגויה בין אינדקס ישן לחדש.

הרצתי שחזור מבודד עם שורות המסד האמיתיות וגופי הפונקציות המקוריים מ-HEAD של האפליקציה (`48c441b8…`): `_linkFromRow`, `injectLinkAnchorMarkers`, `_anchorLinkFromUrl` ו-`linkSourceLinesFromDb`. נוצר הסמן `otzaria://anchor?ref=3747_0&range=1`, פענוחו החזיר את אותו קישור, וקריאת התוכן החזירה את שורת **סט א**, המתחילה **״הוציא עליו כתב ידו שהוא חייב לו״** — כפי שנראה בצילום. האינדקס עובר מ-742 במסד ל-743 במודל `Link`, ובקריאה חוזר ל-742; אין כאן היסט של 1. גם [פתיחת יעד הקישור](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/utils/navigation/talmud_bavli_open_format.dart#L159-L177) משתמשת ב-`link.index2 - 1`.

מקורות בצרכן: [פענוח שורת הקישור](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L811-L842), [שיוך הסמן לקישור](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/combined_view/combined_book_screen.dart#L496-L511), [קריאת שורת היעד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/db_read_worker.dart#L85-L107).

אותו שחזור עבר גם עבור #6110: בטור או״ח תרעו א, שורות 300–301 באותו payload מפנות במפורש לשו״ע או״ח **672:1–2**; במסד זו שורת תרעב. שני המקרים מצביעים על אותה הפרה של חוזה הסמן, ולא על קיזוז מספרי קבוע.

### התיקון הנכון

1. בזמן יצירת סמן הסעיף, להפיק גם תיאור מובנה של העוגן ושל היעד: חלק הטור, הסימן ו-`Point.seif` מטבלת המיפוי. לאחר שקיימים מזהי המקור והיעד, לפתור **את הכתובת המדויקת** בשולחן ערוך וליצור `link` ו-`link_anchor` דטרמיניסטיים. מספר הפסקה של הטור אינו תחליף למספר הסעיף שבמיפוי. ליעד שלא קיים אין לבצע נפילה לסימן סמוך.
2. להעביר את טווחי הסמנים שנוצרו לתהליך הלינקר, ולהחריג דווקא אותם מזיהוי ציטוטים. חשוב להחריג לפני פתרון הציטוטים כדי שתווית מבנית לא תשפיע גם על הקשר הציטוט הבא. אם משנים את הטקסט הנשלח ללינקר, חייבים לשמור מיפוי אופסטים ואת חוזה `source_hash`. גם בייבוא התוצר יש לדחות עוגן אוטומטי שחופף סמן מובנה שכבר קיבל יעד. אין להסיר באופן גורף אזכורים רגילים של ״סעיף א״ מתוך תוכן הספר.
3. להפיק מחדש את הקישורים של הטור ולהסיר את קישורי `LINKER` השגויים הקיימים במסגרת עדכון הספרייה. הוספת קישור תקין לצד הקישור השגוי אינה מספיקה; שינוי מדיניות הקלט/מנוע חייב גם לבטל שימוש חוזר בתוצר הישן. קישורי הסעיפים הדטרמיניסטיים צריכים להיות בבעלות מסלול נפרד מהמסלול המחליף את כל קישורי `LINKER`.

### רגרסיה ורמת הוכחה

יש לשמור את שתי הדוגמאות האמיתיות כ-fixtures: חו״מ עו א → עו א ואו״ח תרעו א → תרעו א. הבדיקה צריכה לעבור מהוספת הסמן דרך יצירת המסד ועד תוכן הריחוף ויעד הפתיחה, ולוודא שאין קישור אוטומטי נוסף על אותו סמן. יש לכסות גם כמה סעיפים באותה שורת טור, סדר סעיפים שאינו סדר מספרי, ויעד חסר.

**רמת הוכחה גבוהה** למקור הקישור השגוי ולדרך שבה האפליקציה מציגה אותו: payload מאומת, מסד אמיתי ושחזור פונקציות צרכן שעבר. השחזור אינו הרצת ממשק Flutter מלאה. לא הורץ מחדש מודל ה-NER/Resolver המקורי, ולכן איני מייחס את בחירת המספר 69 דווקא ל-history או למועמד פנימי שלא תועד; הראיה הישירה היא שהכתובת 69:1 כבר נפלטה עבור הסמן הסינתטי.

<!-- otzaria-issue-audit:2026-11-28:6075 -->

