# #3775 [דיווח מהתוכנה] לא מקושרים המפרשים לריחוף
filed: 2026-11-01 by OtzariaBot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

לא מופיע כמו מפרשים שבלחיצה או ריחוף מופיע חלונית קטנה כמו במש''ב לדוגמא
otzaria://open/book/6096

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99802 |
| מערכת הפעלה | windows "Windows 11 Home" 10.0 (Build 26200) (x64) |
| מקור | ידני |

### צילומי מסך

[image]

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/76919e26-de96-4439-afde-d340c56961b9)

<!-- app-report: 76919e26-de96-4439-afde-d340c56961b9 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-01T12:59:
@Y-PLONI

**Y-PLONI** 2026-11-03T17:09:
**אבחון:** בבדיקת `5fecad2` ו[ספרייה v36](https://github.com/Otzaria/SeforimLibrary/releases/tag/v36-20261101064231) נמצא פער בנתוני „מאמר דבר תורה” (6096): הערות 10–12 שבתצלום קיימות ב־`line_note`, אבל `hasMarker=0`, וההפניות בגוף הן `<sup>10</sup>` וכו׳, ללא `footnote-marker`. [הטעינה](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/data/data_providers/database_library_provider.dart#L1510-L1559) מסווגת אותן כהערות ללא סמן; [יצירת קישורי הריחוף](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/text_book/utils/inline_notes_utils.dart#L80-L131) אינה מקשרת פורמט זה. כך ההערות מוצגות בפאנל בלי קישור מהמספר.

**דרך פעולה:** לתקן במקור הספר או בייבוא את שיוך המספרים לגופי ההערות ולנרמל לפורמט הנתמך, ואז להפיץ עדכון ספרייה. שינוי `hasMarker` לבדו אינו מספיק: דרושים גם סימון HTML תקין ומיקומים תואמים.

**אימות:** לאחר התיקון לבדוק ריחוף ולחיצה על 10–12 בפרק ב מול הפאנל. אומתו הקוד והנתונים העדכניים; גרסת הספרייה של המדווח אינה ידועה ולא בוצע שחזור Windows.

<!-- otzaria-issue-audit:2026-11-03:3775 -->

**yom-chadash** 2026-11-28T21:12:
### השיבוש אותר במקור ההערות, והוא עדיין קיים ב־v41

בדקתי את הצילום, את ספר `6096` ב[מסד v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443), ואת קובצי הספר וההערות מן הקומיט המדויק שמופיע בנתוני הבנייה. האבחנה הקודמת על הערות ללא סמן נכונה; כעת אפשר להצביע גם על מקום התיקון במקור.

**המקור:** ב[קובץ ההערות, שורות 12–14](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/MoreBooks/%D7%A1%D7%A4%D7%A8%D7%99%D7%9D/%D7%90%D7%95%D7%A6%D7%A8%D7%99%D7%90/%D7%A1%D7%A4%D7%A8%D7%99%20%D7%9E%D7%95%D7%A1%D7%A8/%D7%90%D7%97%D7%A8%D7%95%D7%A0%D7%99%D7%9D/%D7%94%D7%A2%D7%A8%D7%95%D7%AA%20%D7%A2%D7%9C%20%D7%9E%D7%90%D7%9E%D7%A8%20%D7%93%D7%91%D7%A8%20%D7%AA%D7%95%D7%A8%D7%94.txt#L12-L14), המספר נכתב כך: `<sup><small>10</sup> … </small>`. זו אינה התבנית `<small><sup>10</sup> … </small>` שהמייבא תומך בה: סדר הפתיחה והסגירה שונה. אותה צורה קיימת בכל **39 ההערות המקושרות** של הספר. לעומת זאת, ב[גוף הספר](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/MoreBooks/%D7%A1%D7%A4%D7%A8%D7%99%D7%9D/%D7%90%D7%95%D7%A6%D7%A8%D7%99%D7%90/%D7%A1%D7%A4%D7%A8%D7%99%20%D7%9E%D7%95%D7%A1%D7%A8/%D7%90%D7%97%D7%A8%D7%95%D7%A0%D7%99%D7%9D/%D7%9E%D7%90%D7%9E%D7%A8%20%D7%93%D7%91%D7%A8%20%D7%AA%D7%95%D7%A8%D7%94.txt#L25-L26) מופיעים `<sup>10</sup>`, `<sup>11</sup>` ו־`<sup>12</sup>` רגילים. [קובץ הקשרים](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/MoreBooks/links/%D7%9E%D7%90%D7%9E%D7%A8%20%D7%93%D7%91%D7%A8%20%D7%AA%D7%95%D7%A8%D7%94_links.json) מקשר כל הערה לפסקה המתאימה; המספרים הללו אינם חסרים ממנו.

**העיבוד:** [תבניות `parseLeadingMarker`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/otzariasqlite/src/commonMain/kotlin/io/github/kdroidfilter/seforimlibrary/otzariasqlite/HearotCompanionMerge.kt#L30-L37) דורשות מספר ללא תג פנימי בתוך `sup`, או `small` שמקיף את כל ההערה. הפתיחה הפגומה אינה מתאימה לאף אחת מהן. לכן [המסלול החלופי של `mergeLine`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/otzariasqlite/src/commonMain/kotlin/io/github/kdroidfilter/seforimlibrary/otzariasqlite/HearotCompanionMerge.kt#L78-L99) מוסיף את כל גוף ההערה בסוף הפסקה, בלי להחליף את המספר שבגוף בסמן מזוהה. כך הטקסט נשמר, אבל עוגן הריחוף אינו נוצר.

**התוצאה בפועל:** השוויתי כל אחד מ־39 גופי ההערות למסד; כולם זהים למקור, כולם `hasMarker=0`, וטקסט שורת הבסיס נשאר זהה למקור. בדוגמאות מהצילום:

| מספר | שורת הבסיס במסד | אינדקס פסקה, מאפס | `noteIndex` | מצב |
|---|---|---:|---:|---|
| 10 | `5925889` | 24 | 0 | ללא סמן |
| 11 | `5925890` | 25 | 0 | ללא סמן |
| 12 | `5925890` | 25 | 1 | ללא סמן |

ב[טעינת ההערות](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/data/data_providers/database_library_provider.dart#L1555-L1605), `hasMarker=0` הופך ל־`marker=null`. [יצירת קישור התצוגה המקדימה](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/text_book/utils/inline_notes_utils.dart#L87-L143) מצמידה `otzaria://book-note` רק לסמן מתאים; היא אינה מקשרת את `sup` הרגיל כאן. זה מסביר מדוע אפשר לראות הערות בפאנל בלי לפתוח אותן מן המספר בגוף.

**דרך הטיפול:** לתקן בקובץ המקור את הקינון של 39 ההערות שאומתו, למשל ל־`<small><sup>N</sup> … </small>`, ולהעביר אותן שוב במסלול המיזוג הקיים. יש לשמור את תוכן ההערה, המספר, מיפוי הפסקה וסדר שתי ההערות בפסקה 25. לאחר הייבוא צפויים סמן `footnote-marker`, גוף משויך ו־`hasMarker=1` עם מיקום התואם לסמן. אין לשנות רק את הדגל במסד, ואין להפוך כל `sup` בספרייה להערת שוליים. כדאי להוסיף בדיקת מקור לקינון זה, כדי שהשגיאה תתגלה לפני הפצת ספרייה נוספת.

**רגרסיה:** ריחוף ולחיצה על 10, 11 ו־12 פותחים כל אחד את הגוף הנכון; 11 ו־12 אינם מתחלפים; כל 39 ההערות נשארות גם בפאנל; אין הערה כפולה בסוף פסקה; שורות הספר, סימניות ומיקומי קישורים קיימים נשמרים בעדכון. יש לבדוק גם הערה תקינה קיימת והערה שבכוונה אין לה עוגן, כדי לשמור את מסלול התצוגה שלה.

רמת ההוכחה גבוהה לשרשרת המקור→עיבוד→נתוני v41→קישור בממשק. הושוו נתונים אמיתיים ונקרא קוד הייצור; לא הורץ גנרטור מתוקן או GUI, ולא נערכו קובצי הספר במסגרת הסקירה. לא נמצא PR חופף שמתקן את המקור הזה.

<!-- otzaria-issue-audit:2026-11-28:3775 -->

