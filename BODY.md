ארגון קוד: שלוש מתודות ארוכות נוספות מחולקות למתודות פרטיות (func41)

שלוש המתודות שסבב func40 השאיר כמועמדות לסבב הבא (TABLE.tsv של prbody/func40-fix). כל commit מטפל במתודה אחת, באותו סדר של פעולות ושל שגיאות. כל המתודות החדשות פרטיות: אף שם ציבורי לא נוסף ואף אחד לא נעלם.

| מתודה | לפני | אחרי | מתודות חדשות |
|---|---|---|---|
| `PluginFileServer._handleRequest` | 117 | 49 | `_setCorsHeaders`, `_serveGrantedFile` |
| `DeclarativeToolbarTemplateCompiler._compile` | 146 | 95 | `_registerBaseItem`, `_compileBinding`, `_readOpenPlugin` |
| `PluginSearchDialogItem.fromPayload` | 152 | 99 | `_rejectUnknownFields`, `_optionalBool`, `_optionalText`, `_parseWhen` |

- **`_handleRequest`**: הכותרות של CORS יצאו למתודה משלהן, וכך גם כל ההגשה של קובץ שהוענק (בדיקה שהקובץ קיים, Content-Type, ‏CSP, ‏Range). הקריאה היא `await` בתוך אותו `try`, ולכן שגיאת IO עדיין נבלעת, ו-`response.close()` עדיין רץ ב-`finally`.
- **`_compile`**: רישום הפריט בלי ה-binding, הקריאה של ה-binding (התוכנית והפלט, מוחזרים כ-record) והבדיקה של `openPlugin`.
- **`fromPayload`**: שלוש בדיקות bool שהיו זהות (`defaultValue`, `persist`, `openPluginOnSubmit`) ושלוש קריאות טקסט שהיו זהות (`resultsTitle`, `resultsAction`, `resultsActionIcon`) הפכו לקריאה למתודה אחת. ההודעות נשארו אותן הודעות.

אף קובץ לא נגע בשום PR פתוח (68 PR), ולא בענפי refactor ו-perf של הסבב.

## בדיקות
- בדיקה משווה (QA): אותם קלטים רצו על dev ‏(1c6c0fe91) ועל הענף, וכל תוצאה נרשמה: 42 פריטים של חלון החיפוש (כל שדה bool כטקסט, כמספר, כ-true, כ-false וכ-null; טקסטים ריקים, באורך הגבול ומעליו; when תקין ולא תקין; שתי שגיאות יחד), 25 פריטים דקלרטיביים של סרגל הכלים (binding חסר, עם שדה עודף, עם תוכנית שאינה קיימת; openPlugin כטקסט, על תפריט, על split, יחד עם action; שתי שגיאות יחד), ו-768 בקשות לשרת הקבצים (GET, ‏HEAD, ‏OPTIONS ו-DELETE × ארבעה מקורות Origin × שישה סוגי Range × txt, ‏html, ‏svg, ‏pdf, קובץ ריק, קובץ שנמחק אחרי הרישום ו-token לא מוכר; קוד התשובה, הגוף וכל הכותרות). 833 התוצאות זהות, כולל הודעות השגיאה וסדר הבדיקות.
- `test/plugins` וכל קובץ תחת `test` שמייבא את `package:otzaria/plugins` (170 פריטים), עם `flutter test -j 2` כמשתמש רגיל: בענף ‎+9999 ~33 -9, וב-dev ‏(1c6c0fe91) ‎+9999 ~33 -9. אותם תשעה כשלים בשניהם: שמונה קבצי עזר בלי `main` שנכנסו לרשימה, ו-`test/tzurat_hadaf/daf_selection_actions_test.dart`, שלא מתקמפל גם ב-dev (‏`DafBookLayout.pairs`).
- `flutter analyze` על שלושת הקבצים: נקי. `dart format`: שלושת הקבצים נקיים.
- `dart tool/ui_lint_cli.dart`: אין הפרות חדשות. `baseline.json` לא השתנה.
- `merge-tree` מול dev: נקי. אף PR פתוח ב-upstream (כל ה-PR מ-7600 ואילך שלא מוזגו) לא נוגע בשלושת הקבצים. `refactor/round-0101` ו-`perf/round-0101`: מתמזגים בלי התנגשות.

<!-- SUITE -->
