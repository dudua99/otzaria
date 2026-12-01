# #5826 [דיווח מהתוכנה] תיאור תלמוד בבלי בבא בתרא PDF
filed: 2026-11-22 by app/otzaria-bot | labels: bug,from-app,platform:windows | assigned: yom-chadash | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

### תיאור

זה נוסח התיאור שנפתח בחלונית 'אודות'

המסכת עוסקת בעיקר בדיני קרקעות.

טעם כפיית מחיצה על השכן היא משום היזק ראיה, וא"כ גם פרק א' עוסק בהרחקת נזקים

כך זה אמור להראות? זה נראה הערה של העורך.

| פרט | ערך |
|---|---|
| סוג | תקלה |
| גרסה | 0.9.98+99803 |
| מערכת הפעלה | windows "Windows 11 Pro" 10.0 (Build 28000) (x64) |
| מקור | ידני |

[הדוח המלא והקבצים (למפתחים)](https://otzaria.org/library/admin/app-reports/9918ce2a-c164-4468-be5f-21bfd3d42d52)

<!-- app-report: 9918ce2a-c164-4468-be5f-21bfd3d42d52 -->
<!-- app-labels: from-app, bug, platform:windows -->

## Comments
**palmoni5** 2026-11-22T21:30:
@Bshlomecha

**yom-chadash** 2026-11-28T18:26:
### אבחון — הערת העריכה נמצאת במקור המטא־נתונים

השיבוש אותר בנתוני הספרייה, והוא עדיין קיים ב־[מסד v41](https://github.com/Otzaria/SeforimLibrary/releases/tag/v41-20261126162443). זו אינה הערה שנוצרה בחלונית ״אודות״: בספר **בבא בתרא, מזהה 124**, השדה `heDesc` מכיל במדויק את הטקסט שצוטט בדיווח, לרבות ״טעם כפיית מחיצה על השכן…״.

המקור הוא הרשומה של בבא בתרא ב־[`ForDB/sefaria_metadata_changes.csv`](https://github.com/Otzaria/otzaria-library/blob/b51a108cbb20148e8b824c8295e89baa5dd19a8c/ForDB/sefaria_metadata_changes.csv#L389): השדה `heDescNew` מכיל את הערת העריכה. השוויתי את קובץ ForDB המדויק שנבחר לבניית v41 אל המסד, ושני השדות, התיאור הקצר והמלא, זהים. לעומת זאת, סכמת בבא בתרא ב־[ייצוא Sefaria של אותה בנייה](https://github.com/Otzaria/SefariaExport/releases/tag/2026-11-26_17-15-45846886986-1) מכילה תיאור קצר אחר, בלי הערה זו. כלומר, נקודת הכניסה היא **שכבת עריכת המטא־נתונים של ForDB**.

[`SeedAllMetadataPostProcess`](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SeedAllMetadataPostProcess.kt#L336-L355) קורא במפורש את `heDescNew`, ו־[שומר אותו כתיאור הספר](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SeedAllMetadataPostProcess.kt#L403-L411). האפליקציה [מעדיפה את התיאור המלא מהמסד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/services/book_details_service.dart#L53-L64), ו־[`splitShortAndFullDescription`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/book_common/view/book_source_dialog.dart#L547-L591) מפריד את הפתיחה החוזרת מההמשך. הרצתי את פונקציית Dart המקורית על ערכי המסד: התקבלו בדיוק הפתיחה ״המסכת עוסקת בעיקר בדיני קרקעות.״ והערת העריכה כפסקה נפרדת.

**הטיפול הנכון:** לתקן את `heDescNew` ברשומת בבא בתרא למלל תיאור מאושר ללא הערת העורך, ואז להחיל מחדש את שלב המטא־נתונים ולהפיץ את עדכון הספרייה. אם מחליטים להשאיר רק תיאור קצר ולמחוק את הארוך, יש להשתמש בערך המפורש `[מחק]`: לפי [חוזה הייבוא](https://github.com/Otzaria/SeforimLibrary/blob/adb91b287dc6085d702819ff9a20d14d6da666bc/generator/sefariasqlite/src/jvmMain/kotlin/io/github/kdroidfilter/seforimlibrary/sefariasqlite/SeedAllMetadataPostProcess.kt#L209-L216), תא ריק פירושו לשמור את הערך הקיים, ולכן ריקון התא לבדו עלול להשאיר את ההערה במסד קיים.

**רגרסיה:** לאמת את הרשומה המתוקנת, את `book.heDesc` לאחר הייבוא ואת חלונית ״אודות״ גם בספר הטקסט וגם ב־PDF המזוהה כאותה מסכת; לבדוק בנפרד החלפה, מחיקה מפורשת ותא ריק. PRs [#4367](https://github.com/Otzaria/otzaria/pull/4367) ו־[#6147](https://github.com/Otzaria/otzaria/pull/6147), העוסקים בתצוגת תיאורים, אינם מתקנים את שורת המקור הזו.

**רמת הוכחה:** התאמת מקור→מסד ושחזור פונקציית עיבוד התיאור נבדקו בפועל. לא הופעל כאן קובץ ה־PDF המדויק של המדווח בממשק Windows, ולא שונו נתוני הספרייה.

<!-- otzaria-issue-audit:2026-11-28:5826 -->

**Bshlomecha** 2026-11-28T21:40:
לא. זו טעות פשוטה בהרבה. זו אינה הערת עריכה אלא ההמשך של סיכום תוכן הפרקים, שהועבר מכאן ל'ערך משנה'. 
הנסוח התקין של תיאורי המסכתות הוכנס ב'משנה'. 
כנראה שב'תלמוד' נשאר הנוסח הישן, לחצאין. איני יודע למה. 
כבר כתבתי בפשטות שבתלמוד בבלי / ירושלמי / תוספתא - אמור להופיע רק המשפט הראשון [ה'קצר'] שבמשניות.
או שיוחלט שבכל אלו אין צריך בכלל תיאורים. ודי במה שמתואר במשנה.


<img width="667" height="621" alt="image" src="https://github.com/user-attachments/assets/60652c15-66fa-4742-ab4a-42459eb87e03" />

