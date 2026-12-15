## מה השתנה

שני קבצים תחת `test/plugins/storage/` — שתי בדיקות חוזקו (בלי הסרות, בלי שינוי ב-`lib/`). נקראו במלואם כל קובצי התיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b38087394 | `plugin_system_database_install_test.dart:615` — כשל בכתיבת הרשאה מחזיר גם את התוסף וגם את ההרשאות | `PluginSystemDatabase.applyPluginInstall` — מופעל מ-`insertOrUpdatePluginWithPermissions` (plugin_system_database.dart:885) | `throwsA(anything)` — כל חריגה, גם שאינה מהכשל שנוצר בטריגר, מספקת את הבדיקה | `:440` באותו קובץ משתמש ב-`isA<SqliteException>` | חוזקה: `SqliteException` עם הודעת `forced-fail`. מוטציה: `applyPluginInstall` זורק `StateError` לגרסה 2.0.0 — הישנה עוברת, החדשה נכשלת |
| 2 | 0ef7d5016 | `plugin_system_database_reorder_test.dart:151` — rolls back when a single statement fails | `PluginSystemDatabase.applyUserOrderUpdates` — קורא עיקרי `updatePluginsUserOrder` (plugin_system_database.dart:701) | אותו `throwsA(anything)` | אין | חוזקה כנ"ל. מוטציות: (א) `StateError` לפני העדכון של `b`; (ב) `rethrow` שבבלוק ה-catch מוחלף ב-`throw StateError(...)` (ה-rollback עדיין רץ, אבל החריגה המקורית אובדת) — בשתיהן הישנה עוברת, החדשה נכשלת |

## בדיקות

- `test/plugins/storage/` (כל 10 הקבצים), `flutter test -j 1`: על הענף 130 עברו, 0 נכשלו, 0 דולגו; על dev ‏(1b20b6096) — 130 עברו, 0 נכשלו, 0 דולגו. אותו מספר בדיקות (אין הסרות).
- כיסוי: לא הוסרה אף בדיקה ולא השתנה קוד שרץ — רק תנאי ה-`expect` הוחמר, כך שהכיסוי של `lib/` זהה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקי.
- השינוי נוגע רק בקבצים תחת `test/`; אין התנגשות מול dev.

<!-- SUITE -->
