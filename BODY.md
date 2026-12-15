## מה השתנה
בקובץ test/plugins/plugin_method_versions_test.dart הוסרו שתי בדיקות כפולות (מתוך 5).

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו | למה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | b6075382d | plugin_method_versions_test.dart:12, לכל method מוכר יש גרסת מינימום במפה | PluginExtendedValidator.knownApiMethods / methodMinVersions — getters לבדיקות בלבד, הנגזרים מ-pluginApiMethods | שתי הקבוצות נגזרות מאותה מפה; ההשוואה נעשית כבר מול ה-spec | plugin_api_catalog_test.dart:13, :87; plugin_spec_freshness_test.dart:297 | הוסרה — כפילות. מוטציה: minVersion ריק ל-method הראשון — שלושת הקבצים הנותרים נכשלים |
| 2 | b6075382d | plugin_method_versions_test.dart:27, כל method במפה הוא method מוכר | כנ"ל | כנ"ל | plugin_api_catalog_test.dart:13; plugin_spec_freshness_test.dart:297 | הוסרה — כפילות. מוטציה: הוספת מפתח 'zz.bogus' למפת הגרסאות — שלושת הקבצים הנותרים נכשלים |

## בדיקות

- `plugin_method_versions_test.dart`: בבסיס 5 בדיקות, בענף 3, כולן עוברות.
- כל קובצי הבדיקה שבשורש `test/plugins/` (7 קבצים): בבסיס (dev הנוכחי, 1b20b6096) 32 עברו; בענף 30 עברו; ההפרש בדיוק שתי הבדיקות שהוסרו; אפס כשלים.
- מוטציות (עותק זמני של `lib/plugins/models/plugin_api_catalog.dart`, הוחזרו), כשהקובץ הישן מראה שהבדיקה שהוסרה הייתה נכשלת:
  - `app.getInfo` בלי גרסת מינימום — נכשלות `plugin_api_catalog_test.dart` (שתי בדיקות), `plugin_spec_freshness_test.dart` ובדיקת הטבלה שנשארה בקובץ.
  - `plugin.requestInstall` (שאינה מתועדת) מקבלת גרסה — נכשלות `plugin_api_catalog_test.dart` (שתי בדיקות), `plugin_spec_freshness_test.dart` ובדיקת הטבלה.
  - שיטה חדשה לא מתועדת עם גרסה (`zz.bogus`) — נכשלות חמש בדיקות בשלושת הקבצים, כולל `כל method בקטלוג מוכר במפרט`.
- ה-getters `knownApiMethods` / `methodMinVersions` מסומנים `@visibleForTesting` ונגזרים מ-`pluginApiMethods`; הם עדיין בשימוש בבדיקות אחרות (`plugin_bridge_handler_test.dart`, `plugin_bridge_permission_table_test.dart`), ולכן אינם קוד מת.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי. השינוי רק ב-`test/`; אין התנגשות עם dev ולא עם אף PR פתוח.

<!-- SUITE -->
