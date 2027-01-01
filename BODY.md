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

Refs #1692 (איכות קוד, לא שינוי התנהגות)

## בדיקות
- קבצי הבדיקה של `test/plugins` ועוד 16 קבצים שמייבאים את שלושת הקבצים, עם `flutter test -j 2`: בענף ‎+5539 ~17 -1, וב-dev ‏(1c6c0fe91) ‎+5539 ~17 -1. הבדיקה היחידה שנכשלת היא אותה בדיקה בשניהם: `plugin_bridge_adapter_test.dart`, "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים". היא נכשלת כשמריצים כ-root, כי root יכול לכתוב לקובץ לקריאה בלבד.
- `flutter analyze` על כל הפרויקט: שגיאה אחת, שקיימת גם ב-dev (`test/tzurat_hadaf/daf_selection_actions_test.dart:275`, `DafBookLayout.pairs`).
- `dart format`: שלושת הקבצים נקיים, ב-dev וגם בענף.
- `dart tool/ui_lint_cli.dart`: אין הפרות חדשות. `baseline.json` לא השתנה.
- `merge-tree` מול 68 ה-PR הפתוחים, `refactor/round-0101` ו-`perf/round-0101`: אין התנגשות חדשה.

<!-- SUITE -->
