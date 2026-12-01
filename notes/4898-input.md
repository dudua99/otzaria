# #4898 [דיווח מהתוכנה] אותיות סימון בהגהות
filed: 2026-11-11 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: dudua99 | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

בהרבה ספרים (הגהות רבינו פרץ על הסמ"ק, וקרבן נתנאל) אין אותיות בהספר כך כשמצויין אצלי קרבן נתנאל ס"ק ל' אין אפשרות לאתר או למצוא בלי לחזור אל הרא"ש ולבדוק

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 10 Pro" 10.0 (Build 19045) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/e64d5b65-8f5d-48ed-9938-95c05ac6d877)

<!-- app-report: e64d5b65-8f5d-48ed-9938-95c05ac6d877 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**dudua99** 2026-11-21T18:26:
תיקון חלקי, להגהות רבינו פרץ על הסמ"ק: Otzaria/SeforimLibrary#155. כל הגהה מקבלת עכשיו את האות של העוגן שלה בטקסט, לפי הסדר בכל סימן. נבדק מול הייצוא האמיתי של ספריא: 709 הגהות ו-709 עוגנים ב-134 סימנים, בלי אף אי-התאמה. החלק של קרבן נתנאל לא נכלל, כי צריך לו מקור (וראו גם SeforimLibrary#153 של palmoni5 על מפרשי הרא"ש).

**yom-chadash** 2026-11-28T20:51:
<!-- otzaria-issue-audit:2026-11-28:4898 -->
### אימות התיקון החלקי ומקור אותיות זמין לחלק מקרבן נתנאל

**הגהות רבינו פרץ על הסמ״ק:** [PR155](https://github.com/Otzaria/SeforimLibrary/pull/155) אכן מוזג, והבדיקה כעת היא מול [המסד המשוחרר v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), לא רק מול קוד ה־PR: כל **709 ההגהות ב־134 סימנים** מכילות את אות הסימון המתאימה. הצלבת [ייצוא ספריא המדויק](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1) העלתה 709 עוגנים בסמ״ק שמכסים בדיוק את אותן ההגהות, לפי מספר ההגהה בכל סימן; גם הגהה יחידה מקבלת אות. זהו תיקון נתונים מאומת ב־v41, בלי לקבוע איזו ספרייה מותקנת אצל המדווח.

**בקרבן נתנאל החסר עדיין קיים, ונמצא מקור שימושי לאותיות ביומא.** בספר הרא״ש על יומא נשמרו **146 תגיות עם `data-label` מפורש**. כולן הוצלבו עם יעד אמיתי בקרבן נתנאל ועם עוגן קיים במסד. אותן אותיות אינן מתווספות לגוף ספר קרבן נתנאל עצמו.

דוגמה מדויקת: ב״הלכות סדר עבודת יום הכפורים״, פסקה ב, ההערה הראשונה בקרבן נתנאל היא שורה `1086802` (ספר `2023`, אינדקס `10`). העוגן בהרא״ש, שורה `10046775`, שומר **`data-order=1` אבל `data-label=ו`**. במסד זהו קישור `13282548` עם `link_anchor.label=ו`, בצד המקור. גוף ההערה נשאר ללא האות ו. מספור אוטומטי לפי ״ההערה הראשונה״ היה מוסיף א ונותן סימון שגוי.

זו אינה חריגה יחידה: **ב־122 מתוך 146 העוגנים ביומא האות המפורשת שונה מהמספר הפנימי של ההערה בגימטריה**. ה־`order` מציין איזה דיבור בתוך היחידה מקושר; ה־`label` מציין את האות המודפסת. הבדיקה מצאה גם 11 הערות נוספות, מתוך 157 בספר, שאין להן תגית כזאת במקור שנבדק. אין להשלים אותיות עבורן בניחוש.

**הסיבה בקוד:** הגנרטור [מחליט אם למספר עלה `Integer` לפי שם הרמה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1260-L1271), עם [חריג מפורש לסמ״ק](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1349-L1356). בכמה סכמות קרבן נתנאל, כגון כתובות, שם הרמה האחרונה ריק ולכן גוף ההערה נשאר ללא מספר; ביומא שם הרמה הוא ״פירוש״, שגם הוא מוחרג ממספור כללי. בביצה ובעירובין שם הרמה שונה ולכן עצם קיום מספרים שם אינו הוכחה שהם אותיות הדפוס. מסלול נפרד כבר יודע [להוסיף אות שמגיעה מטקסט הבסיס](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1105-L1133), אבל [רשימת הספרים שלו מוגבלת לבאר הגולה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBaseTextLetters.kt#L16-L35) ואינה כוללת קרבן נתנאל.

בצרכן, [הזרקת סמנים בקורא](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/view/page_shape/simple_text_viewer.dart#L680-L703) משתמשת בעוגנים מקומיים של השורה. האות ו בדוגמה יושבת בצד הרא״ש; היא אינה קידומת אוטומטית של גוף ההערה בקרבן נתנאל. [PR153](https://github.com/Otzaria/SeforimLibrary/pull/153) שהוזכר כאן תיקן את יחסי המפרשים לרא״ש, ולא את סימונם בתוך ספר ההערות.

**דרך הטיפול:** לשמור מיפוי מפורש של מזהה ההערה לאות המודפסת ולצרף את האות בגנרטור, תוך שמירת הכתובת הקנונית ומניעת קידומת כפולה. ביומא אפשר לבסס את המיפוי על 146 תגיות המקור שכבר אומתו; [בניית כתובת יעד מתוך ההפניה וסדר ההערה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaInlineAnchors.kt#L413-L424) כבר קיימת. יש להכריע במפורש כיצד מטפלים ב־11 ההערות ללא תווית. הוספת שם הספר בלבד לרשימת `BaseTextLettering` לא תספיק: [הקורא הנוכחי דורש תווית לכל הערה באותה יחידה](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SefariaBookPayloadReader.kt#L1105-L1133), ולכן מפה חלקית תגרום לו להיכשל. אין להמיר `order` ל־`label` או להפעיל את חריג הסמ״ק על כל קרבן נתנאל.

בשאר המסכתות צריך לשמר או להשלים מפת אותיות ממקור מוסמך לפי מסכת ומיקום. נבדקו כל קובצי קרבן נתנאל והסכמות שבייצוא, וטבלאות הקישורים: ב־6,072 רשומות קישור מפורטות אין `Char Level Data` שיכול לספק את האותיות החסרות. קשר להרא״ש או סדר פסקאות לבדם אינם מפת אותיות דפוס. כדי לבדוק גם את **ס״ק ל׳ המסוים** שהוזכר בדיווח, המידע המינימלי החסר הוא שם המסכת והמיקום/צילום ההפניה; החסר ביומא והצורך להבדיל בין `order` ל־`label` כבר הוכחו בלעדיו.

**רגרסיה:** דוגמת יומא פסקה ב:1 חייבת לקבל ו, לא א; כל 146 התוויות המאומתות נשמרות, ו־11 החסרות אינן ממוספרות בניחוש. סמ״ק נשאר 709/709, כולל יחידות בנות הגהה אחת; אות שכבר נמצאת בטקסט לא מוכפלת. לאחר הפקה מחדש יש לבדוק גוף הספר, חיפוש/ניווט לפי אות, חלונית המפרשים והעוגן בבסיס. בוצעו הצלבות המקור–המסד וקריאת שרשרת הגנרטור והצרכן; לא הורץ כאן Kotlin או GUI, ולא הופק מסד מתוקן לקרבן נתנאל.

