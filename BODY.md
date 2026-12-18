## מה השתנה

חמישה קבצי בדיקות של התוספים (`test/plugins/`), בלי שינוי ב-`lib/`. שבע בדיקות חוזקו; לא הוסרה אף בדיקה.
- `test/plugins/utils/plugin_icon_resolver_test.dart` — בדיקה אחת חוזקה.
- `test/plugins/models/plugin_book_identity_test.dart` — בדיקה אחת חוזקה.
- `test/plugins/models/plugin_network_allowlist_test.dart` — שלוש בדיקות חוזקו (ארבע בדיקות ערך).
- `test/plugins/storage/plugin_system_database_install_test.dart` ו-`plugin_system_database_reorder_test.dart` — בדיקה אחת בכל קובץ חוזקה.

נקראו במלואם כל קובצי הבדיקות של התוספים (מלבד `test/plugins/services/`, שנבדק בנפרד): כל הבדיקות האחרות נשארו כפי שהן.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 221eb7e38 | `plugin_icon_resolver_test.dart:167` — פער מכוון: light נפתר ב-resolver ונדחה בוולידציה | `pluginIconFromName` — 25 קריאות ב-`lib/` (בהם `main_window_screen.dart`, `plugin_toolbar_actions.dart`, `plugin_search_field_actions.dart`) | `expect(pluginIconFromName('document_24_light'), isNotNull)` — הערך המדויק ידוע ונבדק רק שאינו null, כך שכל סמל שגוי היה עובר | אין | חוזקה: מושווית ל-`FluentIcons.document_24_light`. מוטציה: `plugin_icon_resolver.dart` מחזיר תמיד `home_24_regular` לשם פלואנט — הבדיקה הישנה עוברת, החדשה נכשלת |
| 2 | f48851b2c | `plugin_book_identity_test.dart:20` — source מבדיל בין IDs חופפים | `PluginBookIdentity.keyOf` — אין קורא ב-`lib/` (ראו "קוד מת") | `expect(keyOf(libraryBook), isNot(userBook))` משווה record ל-`TextBook` ולכן תמיד אמת | אין | חוזקה: `keyOf` מול `keyOf`. מוטציה: `source: "library"` קבוע ב-`keyOf` — הישנה עוברת, החדשה נכשלת |
| 3 | 533be0273 | `plugin_network_allowlist_test.dart` — "מתיר URL מהרשימה ותתי-נתיביו" | `matchingNetworkAllowlistPrefix` — קורא עיקרי `plugin_network_access_resolver.dart` | `isNotNull` בלבד; הערך המוחזר (הקידומת שהותאמה) ידוע | אין | חוזקה: `equals(allowlist[i])`. מוטציה: החזרת `"x"` בנקודת ההחזרה של הפונקציה — הישנה עוברת, החדשה נכשלת |
| 4 | 533be0273 | שם — "host חשוף מתיר כל פורט/נתיב על אותו host" ו-"URL מלא עם פורט מתיר רק את אותו פורט" | `matchingLoopbackPrefix` — קורא עיקרי `plugin_network_access_resolver.dart` | אותו `isNotNull` | אין | חוזקה: הערך המדויק. מוטציה: `return "x"` בשתי נקודות ההחזרה — הישנות עוברות, החדשות נכשלות |
| 5 | 533be0273 | שם — "matchingLoopbackPrefix: host חשוף נועל לכתובת המדויקת" | כנ"ל | אותו `isNotNull` | אין | חוזקה כנ"ל, אותה מוטציה |
| 6 | ef1139b23 | `plugin_system_database_install_test.dart:744` — כשל בכתיבת הרשאה מחזיר גם את התוסף וגם את ההרשאות | `PluginSystemDatabase.applyPluginInstall` — מופעל מ-`insertOrUpdatePluginWithPermissions` | `throwsA(anything)` — כל חריגה, גם שאינה מהכשל שנוצר בטריגר, מספקת את הבדיקה | `:275`, `:485`, `:521` באותו קובץ משתמשות ב-`isA<SqliteException>` | חוזקה: `SqliteException` עם הודעת `forced-fail`. מוטציה: `applyPluginInstall` זורק `StateError` לגרסה 2.0.0 — הישנה עוברת, החדשה נכשלת |
| 7 | b3b62b2a9 | `plugin_system_database_reorder_test.dart:151` — rolls back when a single statement fails | `PluginSystemDatabase.applyUserOrderUpdates` — קורא עיקרי `updatePluginsUserOrder` | אותו `throwsA(anything)` | אין | חוזקה כנ"ל. מוטציה: `StateError` לפני העדכון של `b` — הישנה עוברת, החדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)

- `PluginBookIdentity.keyOf` והטיפוס `PluginBookIdentityKey` (`lib/plugins/models/plugin_book_identity.dart`) — `git grep` ב-`lib/` מראה רק את ההגדרה; `uidOf` משתמש ב-`BookIdentity.keyOf`. נבדק רק בבדיקה #2 ובשתי בדיקות ב-`test/external_catalog/external_catalog_repository_test.dart`.

## בדיקות

- `test/plugins/utils/`, `test/plugins/models/`, `test/plugins/storage/`: בבסיס (upstream/dev 1f3cddd86) 548 עברו, 0 נכשלו, 0 דולגו; בענף 548 עברו, 0 נכשלו, 0 דולגו — מספר הבדיקות לא השתנה (לא הוסרו בדיקות).
- כיסוי (`--coverage` על שלוש התיקיות, בבסיס ובענף): 4868 שורות קוד מכוסות בשניהם, 0 שורות שאיבדו כיסוי.
- `dart analyze` ו-`dart format --set-exit-if-changed` על חמשת הקבצים: נקי.
- השינוי רק ב-`test/`; אף PR פתוח לא נוגע בקבצים.

- בדיקה חוזרת בלתי תלויה (Flutter 3.50.1, Linux, בסיס upstream/dev `1f3cddd86`): שלוש התיקיות — בסיס 548 עברו, ענף 548 עברו, 0 נכשלו. כיסוי: 4868 בבסיס, 4867 בענף; השורה היחידה שהשתנתה, `lib/core/error_log_file.dart:202` (המתנה לכתיבת יומן ברקע), תלויה בתזמון ומורצת על ידי קובץ שלא שונה (`plugin_system_database_read_failure_test.dart`); בהרצה נפרדת שלו בענף היא מכוסה.
- כל שבע המוטציות שבטבלה הורצו מחדש בעותק נפרד של הקוד: בכל אחת הבדיקה הישנה (מ-`dev`) עוברת והבדיקה החדשה נכשלת. בשורות 1, 6 ו-7 המוטציה מכשילה גם בדיקות אחרות בקובץ, אבל הבדיקה שחוזקה עצמה עוברת בגרסה הישנה ונכשלת בחדשה.

<!-- SUITE -->
