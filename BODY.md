## מה השתנה

שני קבצים תחת `test/plugins/storage/` — שתי בדיקות חוזקו (בלי הסרות, בלי שינוי ב-`lib/`). נקראו במלואם כל קובצי התיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b38087394 | `plugin_system_database_install_test.dart:615` — כשל בכתיבת הרשאה מחזיר גם את התוסף וגם את ההרשאות | `PluginSystemDatabase.applyPluginInstall` — מופעל מ-`insertOrUpdatePluginWithPermissions` (plugin_system_database.dart:885) | `throwsA(anything)` — כל חריגה, גם שאינה מהכשל שנוצר בטריגר, מספקת את הבדיקה | `:440` באותו קובץ משתמש ב-`isA<SqliteException>` | חוזקה: `SqliteException` עם הודעת `forced-fail`. מוטציה: `applyPluginInstall` זורק `StateError` לגרסה 2.0.0 — הישנה עוברת, החדשה נכשלת |
| 2 | 0ef7d5016 | `plugin_system_database_reorder_test.dart:151` — rolls back when a single statement fails | `PluginSystemDatabase.applyUserOrderUpdates` — קורא עיקרי `updatePluginsUserOrder` (plugin_system_database.dart:701) | אותו `throwsA(anything)` | אין | חוזקה כנ"ל. מוטציה: `StateError` לפני העדכון של `b` — הישנה עוברת, החדשה נכשלת |

## בדיקות

- `flutter test test/plugins/storage/` על הענף: עברו כולן (אותו מספר בדיקות כמו בבסיס).
- `dart format`: נקי.

<!-- SUITE -->
