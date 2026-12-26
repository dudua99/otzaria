## test/plugins/services/

## מה השתנה
קובץ אחד: test/plugins/services/plugin_runtime_dispatcher_test.dart — הוסרה בדיקה כפולה אחת וחוזקה בדיקה אחת שלא הייתה נכשלת אילו ההתנהגות נשברה. נקראו במלואם 6 קבצים (149 בדיקות): plugin_settings_access_policy, plugin_webview_failure_log, plugin_webview_permission_gate, plugin_new_tab_page_service, plugin_event_divine_names — כולן נשארו. לא שונה קוד ב-lib/.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 300adba8a | test/plugins/services/plugin_runtime_dispatcher_test.dart:929 'foreground event falls back to background when no foreground exists' | `PluginRuntimeDispatcher._selectEventTargets` (נפילה לרקע) — כל `dispatchEvent` ב-lib | רק מופע רקע רשום, theme.changed בלי viewId, והרקע מקבל אירוע אחד — בדיוק הצעד האחרון של בדיקה אחרת באותו קובץ, עם אותה הגדרה ואותה בדיקה | test/plugins/services/plugin_runtime_dispatcher_test.dart:808 'כשאין מופע בחלון, האירוע אינו עובר למופע הרקע' | הוסרה — כפילות. מוטציה: ביטול הנפילה לרקע (plugin_runtime_dispatcher.dart:2194) — נכשלות :808, :618 ו-'כשכל המופעים הקדמיים מושהים — האירוע נופל לרקע' |
| 2 | c4ec4c9a8 | test/plugins/services/plugin_runtime_dispatcher_test.dart:1778 'עם הרשאת ריצה ברקע — האירוע נכנס לתור ההערה ולא נפתח דף' | `dispatchEventToPlugin` → `PluginLazyActivationService.queueTargetedEvent` (לחיצות בסרגל ובתפריט של תוסף בלי מנוע חי) | השם מבטיח שהאירוע נכנס לתור ומעיר את המנוע, אבל נבדק רק שלא נפתח דף; גם אירוע שנזרק בשקט עבר | 'תנאי when שמתקיים — המנוע מוער כרגיל' בודקת הערה רק עם תנאי when | חוזקה: נרשם מפעיל רקע, ונבדק שהתוסף הוער ושההפעלה ממתינה (isBootPending). מוטציה: plugin_lazy_activation_service.dart:385 בלי `_activate(pluginId)` — הישנה עוברת, החדשה נכשלת |

## בדיקות
- test/plugins/services, בסיס upstream/dev f742cba60 מול הענף: עברו 2367 / דולגו 12 / 0 נכשלו → עברו 2366 / דולגו 12 / 0; ההפרש הוא הבדיקה שהוסרה.
- כיסוי (`--coverage test/plugins/services`): 23317 שורות מכוסות בבסיס → 23327 בענף, 0 שורות שאבדו (10 השורות הנוספות תלויות תזמון).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- רק test/ השתנה; בבדיקה שהוסרה לא היה תג issue.

- בדיקה בלתי תלויה (הוסרה): הבדיקה שהוסרה רשמה מופע רקע בלבד ושלחה theme.changed בלי חלון; הצעד האחרון של :808 עושה בדיוק את זה ובודק את אותו דבר (אירוע אחד, theme.changed). מוטציה: הנפילה לרקע ב-_selectEventTargets מחזירה רשימה ריקה (plugin_runtime_dispatcher.dart:2195) — נכשלות :808, 'קדמי בחלון אחר אינו גונב מסירה ממנוע הרקע' ו-'כשכל המופעים הקדמיים מושהים — האירוע נופל לרקע'.
- בדיקה בלתי תלויה (חוזקה): המוטציה חוזרה (plugin_lazy_activation_service.dart:385 בלי `_activate(pluginId)`) — הבדיקה הישנה בבסיס עוברת, החדשה נכשלת (יחד עם 4 בדיקות הערה אחרות בקובץ).
- ספירות: 2367/0/12 → 2366/0/12, זהה למדווח. כיסוי של הקובץ שהשתנה לבדו: 2000 = 2000 שורות, 0 אבדו. בהרצה של כל התיקייה (בסיס וענף במקביל) נמדדו 94 שורות שונות ב-lib/search ו-lib/core — מקבצי בדיקה שלא השתנו, ולכן תלויות תזמון ולא מהשינוי.

<!-- SUITE -->
