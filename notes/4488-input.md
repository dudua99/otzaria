# #4488 [דיווח מהתוכנה] כותרות שגויות בשפתי כהן
filed: 2026-11-07 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

הכותרות בספר ש"ך על השו"ע מטעות. במקום 'סעיף קטן' כתוב 'סעיף'.
כמו כן אין הפניות על ידי אותיות בגוף דברי השו"ע לש"ך.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99800 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/7fbe8132-aac2-4a19-982e-88d2b8a680d6)

<!-- app-report: 7fbe8132-aac2-4a19-982e-88d2b8a680d6 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**dudua99** 2026-11-21T18:26:
תיקון בצינור הבנייה של הספרייה, לחלק 1 ("סעיף" במקום "סעיף קטן" בתוכן העניינים): Otzaria/SeforimLibrary#154. המקור הוא `heSectionNames` של ספריא, ולכן התיקון הוא רשימה מפורשת של שלושת הספרים: ש"ך יו"ד, ש"ך חו"מ וקצות החושן. מזהי השורות לא משתנים, ותוכן העניינים החלופי של הסעיפים נשאר כמו שהיה. חלק 2 (אותיות הש"ך בגוף השו"ע) כבר תוקן ב-SeforimLibrary#144 ויגיע ב-v39.

**yom-chadash** 2026-11-28T20:51:
<!-- otzaria-issue-audit:2026-11-28:4488 -->
### הכותרות עדיין שגויות ב־v41; תיקון ציוני האותיות כבר נמצא בנתונים שנבדקו

בדקתי בנפרד את שני חלקי הדיווח ב־[ספרייה v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), מול [ייצוא ספריא המדויק שממנו נבנתה](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1), הגנרטור של ההפצה והצרכן ב־`dev@48c441b`. יש עדכון מהותי לעומת התגובה הקודמת: [PR 154](https://github.com/Otzaria/SeforimLibrary/pull/154) **נסגר ללא מיזוג**. ההחלטה בשרשור הייתה [לתקן בספריא ולא להוסיף דריסה מקומית](https://github.com/Otzaria/SeforimLibrary/pull/154#issuecomment-7079553148). לעומתו, [PR 144](https://github.com/Otzaria/SeforimLibrary/pull/144), המטפל בעוגנים להערות המחולקות לפסקאות, מוזג ב־17 בנובמבר.

**1. „סעיף” במקום „סעיף קטן”: השם השגוי כבר מגיע במטא־נתונים.**

בשתי סכמות המקור, `Siftei_Kohen_on_Shulchan_Arukh,_Yoreh_De'ah.json` ו־`Siftei_Kohen_on_Shulchan_Arukh,_Choshen_Mishpat.json`, צומת התוכן הראשי מוגדר כך:

```text
sectionNames:   Siman / Seif / Paragraph
heSectionNames:  סימן / סעיף / פסקה
addressTypes:   Siman / Seif / Integer
```

[קורא המטא־נתונים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1311-L1325) מעדיף את `heSectionNames` שסופק, ו[יצירת הכותרת](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1179-L1199) מחברת את שם הרמה לאות. לכן במסד מתקבל בפועל `<h3>סעיף א</h3>`: בש״ך יו״ד, ספר `3855`, שורה `2972904`; ובש״ך חו״מ, ספר `3856`, שורה `2986633`. בשניהם זו שורה 3 באינדקס המתחיל ב־0, ולא שינוי שעושה מסך תוכן העניינים. [מתאם תוכן העניינים באפליקציה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/migration/models/model_adapters.dart#L8-L20) מעביר את טקסט הכותרת כפי שנקרא.

הטיפול המתאים להחלטת המתחזקים הוא לתקן במקור את שם רמת סעיפי הש״ך ל־„סעיף קטן”, ואז להפיק מחדש את הייצוא והספרייה. זה תיקון של רמת התוכן הראשית בשני הספרים; אין להחליף כל `Seif` בספרייה, לשנות את הכתובות הקנוניות או להחיל אותו אוטומטית על נספחי „קיצור דיני ספק ספיקא” ו„דיני מיגו”. אם התיקון במקור משנה גם את שמות הרמות באנגלית, צריך להתאים במפורש את [זיהוי הפסקה שבתוך סעיף קטן](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L707-L724), כדי שתיקון הכותרת לא יבטל את עוגני ההפניה. שינוי הטקסט של כותרת `h3` משנה גם את המפתח הטבעי שלה; לכן יש לשמר את מזהה שורת הכותרת בעזרת מיפוי מפורש למפתח הישן דרך `lineKeyHashOverrides` או מסלול הגירה מתאים, בדומה למסלול השימור הקיים ביצירת הכותרות. שמירת הכתובת הקנונית לבדה אינה מבטיחה זאת. לא נמצא בנתוני v41 תיקון שכבר משנה כותרות אלה.

**2. ציוני הש״ך בגוף השו״ע: קיימים כעת עוגנים שמגיעים עד ההערה הנכונה.**

תיקון 144 מטפל במבנה `סימן:סעיף קטן:פסקה`: כאשר אין שורת תוכן בכתובת של הסעיף הקטן עצמו, [הגנרטור פותר לפסקה הראשונה רק בסכמה המתאימה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaInlineAnchors.kt#L294-L317). לאחר מכן הוא [מוסיף עוגן לקישור שכבר קיים](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaInlineAnchors.kt#L347-L365), עם האות מתג המקור, או מגימטריית `data-order`.

בדיווח לא צוין סימן מסוים. לכן בדקתי שתי דוגמאות מזוהות, אחת בכל חלק, ולא ייחסתי אותן להתקנת המדווח:

| מקום בשו״ע | נתון המקור והעוגן ב־v41 | היעד שנפתח בבדיקת הצרכן |
|---|---|---|
| יו״ד ק:א | `Siftei Kohen`, `data-order="1"`; קישור `6538814`, תו גלוי 37, תווית א | ש״ך יו״ד ק:א:א, שורה `2976644` |
| חו״מ ק:ב | `Siftei Kohen`, `data-order="1"`; קישור `6120815`, תו גלוי 70, תווית א | ש״ך חו״מ ק:א:א, שורה `2991877` |

שורות השו״ע תואמות בייט־לבייט למקור אחרי הוספת מספר הסעיף והפרדת שורת הנושא, כפי שמוגדר ב[טרנספורמציית הנושא](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaSimanTopicLines.kt#L27-L49). גם גופי שתי הערות הש״ך זהים למקור. בסך הכול נמצאו בין כל ספר שו״ע לפירוש הש״ך שלו **6,595 רשומות עוגן ביו״ד ו־4,990 בחו״מ**. הספירה אינה טענה שכל קישור צריך עוגן או שכל סימן נבדק ידנית.

הרצתי על שתי רשומות האמת את פונקציות Dart המקוריות של פענוח קישור, הזרקת סמן, פענוח כתובת הסמן וקריאת יעדו. בשתיהן נוצרה האות א, והקריאה החזירה את גוף ההערה המדויק לעיל. זו בדיקת פונקציות, לא הרצת ממשק Windows של המדווח. [הקורא בפועל](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/combined_view/combined_book_screen.dart#L455-L479) מפעיל את המסלול כשציוני העוגנים מוצגים ובנוסח הראשי; בנוסח חלופי הוא נמנע מהזרקה, משום שהמיקומים ממופים לנוסח הראשי.

**בדיקת קבלה:** אחרי תיקון שם הרמה, הכותרות ותוכן העניינים צריכים להציג „סעיף קטן” בשני ספרי הש״ך, בלי לשנות את יעדי הפירושים או את נספחיהם. יש לאמת שמזהי כותרות `2972904` ו־`2986633` נשמרים אחרי שינוי התווית, ולא רק שתוכן העניינים נראה תקין. יש להשאיר את שתי דוגמאות העוגן לעיל כבקרות, ולבדוק את התנאי של פסקה בתוך סעיף קטן לעומת פסקה מסוג אחר. בצד הממשק יש לבדוק את הנוסח הראשי עם הצגת הציונים פעילה, כיבוי שלהם, ופתיחת היעד מהאות.

הכותרת השגויה הוכחה בנתוני ההפצה. קיומם ויעדיהם של העוגנים הוכחו בשתי הדוגמאות, אך אין כאן הוכחה שהבינארי והספרייה שהותקנו בזמן הדיווח כבר כללו אותם. אם האותיות עדיין חסרות בספרייה מעודכנת, הפרט החסר המינימלי הוא **גרסת הספרייה, חלק וסימן, והאם מדובר בנוסח הראשי ובציונים פעילים**; אז אפשר לבדוק את התג והעוגן המדויקים, בלי להניח שכל הש״ך עדיין חסר.

