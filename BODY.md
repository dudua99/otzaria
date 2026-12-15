## מה השתנה
בקובץ test/plugins/plugin_method_versions_test.dart הוסרו שתי בדיקות כפולות (מתוך 5).

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו | למה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | b6075382d | plugin_method_versions_test.dart:12, לכל method מוכר יש גרסת מינימום במפה | PluginExtendedValidator.knownApiMethods / methodMinVersions — getters לבדיקות בלבד, הנגזרים מ-pluginApiMethods | שתי הקבוצות נגזרות מאותה מפה; ההשוואה נעשית כבר מול ה-spec | plugin_api_catalog_test.dart:13, :87; plugin_spec_freshness_test.dart:297 | הוסרה — כפילות. מוטציה: minVersion ריק ל-method הראשון — שלושת הקבצים הנותרים נכשלים |
| 2 | b6075382d | plugin_method_versions_test.dart:27, כל method במפה הוא method מוכר | כנ"ל | כנ"ל | plugin_api_catalog_test.dart:13; plugin_spec_freshness_test.dart:297 | הוסרה — כפילות. מוטציה: הוספת מפתח 'zz.bogus' למפת הגרסאות — שלושת הקבצים הנותרים נכשלים |

## בדיקות
- plugin_method_versions_test.dart: בבסיס 5 בדיקות, בענף 3, כולן עוברות. dart analyze ו-format נקיים; ההפרש מול dev הוא קובץ test/ אחד.
<!-- SUITE -->
