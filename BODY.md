## test/plugins/services/

## מה השתנה
קובץ אחד: test/plugins/services/plugin_usage_tracker_test.dart — חוזקה בדיקה אחת שלא הייתה נכשלת אילו ההתנהגות שבשמה נשברה. נקראו במלואם 8 קבצים של test/plugins/services שנוספו או השתנו ב-dev מאז 29.12 (plugin_usage_tracker, plugin_usage_entry_points, unused_plugins_notifier, bundled_plugin_seed_service, bundled_plugin_upgrade_concurrency, plugin_dev_loader_service, plugin_installer_service, plugin_report_service), והושוו לבדיקות האחיות שמשתמשות באותו קוד — כל השאר נשארו. לא שונה קוד ב-lib/.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 7cecc0fd3 | test/plugins/services/plugin_usage_tracker_test.dart:132 'הפעלה מחדש פותחת תקופה חדשה ושומרת את השימוש האחרון' | `PluginUsageTracker.restart` — נקרא מ-plugin_system_bloc.dart:1096 (הפעלת תוסף מושבת) ו-:1134 (בחירה במצב בטוח); יום השימוש האחרון מוצג דרך `lastUsedOf` ב-plugin_settings_screen.dart:505, unused_plugins_dialog.dart:181, tools_management_panel.dart:1343 | השם מבטיח שיום השימוש האחרון נשמר, אבל נבדק רק `expect(h.tracker.lastUsedOf('ext'), isNotNull)`; restart שדורס את היום ביום הנוכחי עבר | אין — שאר הבדיקות של `lastUsedOf` לא קוראות ל-restart | חוזקה: נבדק התאריך המדויק של השימוש (`usedOn`) ושהספירה התאפסה (`idleDaysOf == 0`). מוטציה: plugin_usage_tracker.dart:221 `lastUsed: _day` במקום `record.lastUsed` — הבדיקה הישנה וכל 550 הבדיקות שנוגעות במעקב (11 קבצים) עוברות; החדשה נכשלת (2026-04-10 במקום 2026-03-01) |

## בדיקות
- test/plugins/services, בסיס upstream/dev aa70ad07f מול הענף: עברו 2460 / דולגו 12 / 0 נכשלו → עברו 2460 / דולגו 12 / 0 נכשלו (אותו מספר — רק נוספו בדיקות לבדיקה קיימת).
- כיסוי (`--coverage test/plugins/services`): 24562 שורות מכוסות בבסיס = 24562 בענף, 0 שורות שאבדו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- רק test/ השתנה; אף PR פתוח לא נוגע בקובץ; לא הוסרו שורות עם תג issue.

<!-- SUITE -->
