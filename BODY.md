## מה השתנה
`test/plugins/view/plugin_background_host_test.dart`: חוזקה בדיקה אחת (ללא שינוי בקוד היישום), ובקומיט נפרד `dart format` על שורות שלא היו מפורמטות ב-dev. אף בדיקה לא הוסרה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 4c8466961 | :606 "הצהרה על run_on_startup בלי הרשאה מוענקת — לא מאותחלת" | השער `app.run_on_startup` ב-`PluginStartupContributionsService` (plugin_startup_contributions_service.dart:295), שמחליט אם תוסף נרשם להערה עצלה; `PluginBackgroundHost` (main_window_screen.dart:4206) מרים את המופע כשההערה מגיעה | ה-host מאתחל את הסביבה רק דרך `PluginLazyActivationService` (רישום + אירוע). הבדיקה לא חיווטה את שירות התרומות ולא שלחה אירוע, כך ש-`initializeCalls` היה 0 בכל מקרה — מחיקת השער לא הפילה אותה | plugin_startup_contributions_service_test.dart:607 "lazy activation requires the app.run_on_startup permission" — בודקת את השער ברמת השירות, בלי ה-host | חוזקה: השירות מסונכרן (`forTesting`, מול שירות ההערה האמיתי) עם אירוע הערה מוצהר (`notes.changed`), התרומות מאושרות ורק `app.run_on_startup` חסרה; האירוע נשלח ו-`initializeCalls` נשאר 0. ה-sync רץ ב-`tester.runAsync` כי הוא כותב ל-DB אמיתי. מוטציה: מחיקת השער בשורה 295 — הישנה וכל 31 האחרות בקובץ עוברות, החדשה נכשלת (Expected 0, Actual 1) |

שתי הבדיקות השכנות (:590 "אין תוספים כלל", :597 "תוסף ללא הצהרת run_on_startup") נשארו כמות שהן: הן מתעדות שטעינת ה-host לבדה אינה מאתחלת דבר, ואין להן שער נפרד בקוד (הצהרה בלי הרשאה נבדקת בבדיקה שחוזקה).

## בדיקות
- כל 47 קובצי הבדיקה ב-`test/plugins/view/` (כולל `widgets/`), `tool/flutter_test_in_ram.sh --coverage`: בסיס upstream/dev c9c41a09b — 645 עברו, 4 דולגו, 0 נכשלו; ענף — 645 עברו, 4 דולגו, 0 נכשלו.
- כיסוי (`coverage/lcov.info`): שורות "אבדו" רק בקוד תלוי-תזמון שאינו קשור לשינוי — בריצה אחת process_tree_sampler.dart:467 (`on FileSystemException` בקריאת `/proc`), ובריצה אחרת developer_diagnostics.dart:566-572 (רישום פריים איטי, תלוי עומס המעבד). בענף נוספו שורות כיסוי ב-plugin_toolbar_registry.dart וב-plugin_system_database.dart.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי. שינוי רק תחת `test/`.
<!-- SUITE -->
