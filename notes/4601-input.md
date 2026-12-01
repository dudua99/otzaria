# #4601 [דיווח מהתוכנה] שו"ת הרשב"א חלק א
filed: 2026-11-08 by OtzariaBot | labels: from-app,suggestion,platform:windows | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

חסר רוב רובם של הסימנים בחלק זה. יישר כח!

| פרט | ערך |
|---|---|
| סוג | הצעה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/3ec9c7a8-3939-4a22-be43-2c4c19eae0e7)

<!-- app-report: 3ec9c7a8-3939-4a22-be43-2c4c19eae0e7 -->
<!-- app-labels: from-app, suggestion, platform:windows -->

## Comments
**yom-chadash** 2026-11-28T21:02:
<!-- otzaria-issue-audit:2026-11-28:4601 -->
### החסר מאומת: מקור הייבוא מכיל ארבע תשובות בלבד

ב[ספריית v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), **שו״ת הרשב״א חלק א, ספר `5751`**, יש רק ארבע תשובות: **קנ, רנג, שצה, תיג**. הן כוללות יחד 12 פסקאות תוכן; 18 השורות הכוללות כוללות גם כותרת ספר, מחבר וארבע כותרות תשובה. תוכן העניינים מכיל בדיוק את ארבע התשובות האלה. זהו חסר ממשי בנתונים המשוחררים, ולא רק שאלה של פתיחת תוכן העניינים.

בדקתי את [ייצוא ספריא המדויק שממנו נבנה המסד](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1), כולל **כל שלוש הגרסאות העבריות שנמצאות בו**:

| קובץ גרסה במקור | תשובות שיש בהן תוכן | מספר פסקאות |
|---|---|---:|
| Wien 1812 | קנ | 3 |
| YU Torah miTzion Beit Midrash | רנג | 2 |
| Bnei Brak 1958 | שצה, תיג | 7 |
| `merged.json` | קנ, רנג, שצה, תיג | 12 |

ב־`json/Responsa/Rishonim/Rashba/Teshuvot haRashba part I/merged.json` המערך מגיע עד מקום 413, אבל רוב איבריו ריקים. **413 הוא מספר המיקום האחרון במערך, ולא מספר תשובות קיימות.** כל 12 הפסקאות הלא־ריקות הושוו לשורות המסד, והן זהות בייט־לבייט לאחר הסרת קידומת המספור שהגנרטור מוסיף. גם מיזוג שלוש הגרסאות הזמינות אינו מספק את יתר הספר. בבדיקה הנוכחית גם [API ספריא עבור תשובה א](https://www.sefaria.org/api/texts/Teshuvot_haRashba_part_I.1?context=0) מחזיר מערך עברי ריק.

**מקום הטיפול:** [הגנרטור בוחר את קובץ `merged.json`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L77-L104), [עובר על איברי המערך ומדלג על איברים ריקים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1159-L1175) תוך [שימור הכתובת של כל איבר](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1219-L1242). במקרה הזה הוא לא השמיט פסקאות שקיימות בקלט. [מסלול הקריאה באפליקציה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/repository/text_book_repository.dart#L153-L186) טוען את [שורות הספר הקיימות במסד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L1780-L1787); אין בו טקסט של התשובות החסרות שאפשר לחשוף באמצעות שינוי מסנן או אינדוקס מחדש.

**הטיפול הנכון הוא השלמת מקור התוכן של חלק א**, ממהדורה מזוהה ומאומתת, ואז יצירה מחדש של נתוני הספר. יש לשמור מספרי תשובות קנוניים ומפת התאמה לפסקאות הקיימות; אין לדחוס את ארבע התשובות למספרים א–ד, להוסיף כותרות ריקות, או להחליף את הספר בקובץ מלא בלי להתאים את הקישורים והמיקומים. ויקיטקסט מכיל גם קטעים מחלק א, אך [דף הספר שלו](https://he.wikisource.org/wiki/תשובות_הרשב%22א) אינו אסמכתה לכך שכל החלק הושלם. עד שההשלמה קיימת, כדאי לציין בתיאור הספר שהנוסח הנוכחי חלקי.

**רגרסיה:** רשימת התשובות בעלות תוכן במקור החדש מול המסד ותוכן העניינים; שמירת 12 הפסקאות הקיימות ומספרי קנ/רנג/שצה/תיג; פתיחה וחיפוש בתשובות שהתווספו, ואימות קישורים וסימניות קיימים. בדיקת קבלה צריכה להשוות לרשימת תשובות במהדורת המקור שנבחרה, ולא להסתפק במספר המקסימלי שבמערך.

**גבול ההוכחה:** הושוו המקור, שלוש הגרסאות, כל פסקאות המסד ותוכן העניינים ונקרא מסלול הייבוא והקריאה. לא הורץ GUI ולא נבדק המסד המקומי הישן של המדווח. לא נקבע מדוע ספריא הזינה מלכתחילה רק את ארבע התשובות האלה; הנתונים מוכיחים שהחסר קודם לייבוא באוצריא. לא נמצא PR ישיר ל־#4601 באפליקציה או בגנרטור.

