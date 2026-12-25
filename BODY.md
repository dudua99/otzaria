## test/plugins (חוץ מ-services)

## מה השתנה
קובץ אחד: `test/plugins/view/plugin_install_screen_test.dart` — שתי בדיקות שבדקו את אותו סדר הצגה של ההרשאות אוחדו לבדיקה אחת (‎-1 בדיקה, אף השוואה לא אבדה).

נבדקו שלושת קובצי הבדיקה ש-dev שינה במיזוג של #8180 (סידור ההרשאות לפי נושאים): `plugin_permission_groups_test` (חדש, 8 בדיקות — כולן נשארו), `plugin_permission_labels_test` (שינויי ניסוח והסרת בדיקת הסדר הישנה — נשאר כמו שהוא), ו-`plugin_install_screen_test` (2 בדיקות חדשות ו-6 שינויי טקסט — בדיקה אחת אוחדה).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | fcd738fec | plugin_install_screen_test.dart:502 "הרשאות כבויות כברירת מחדל מוצגות לפני האחרות" | `orderedPluginPermissions` (lib/plugins/models/plugin_permission_groups.dart) — דרך `resolvePluginInstallDecision` (plugin_install_decision.dart:79) למסך ההתקנה, ו-plugin_settings_screen.dart:317; הכותרות מ-`pluginPermissionRows` | השם מבטיח כלל "כבויות קודם" שאין היום בקוד: הסדר נקבע רק לפי נושא (`PluginPermissionGroup`). ההשוואות שלה עוברות כי נושאי "רכיבים" ו"רקע" באים לפני "המידע האישי" ו"כללי" — אותו סדר שבודקת הבדיקה של #8178 באותו קובץ. ייחודי לה רק מיקום נושא הרקע. | plugin_install_screen_test.dart:531 "כל נושא מופיע תחת כותרת אחת, בסדר קבוע (issue #8178)"; ברמת המודל plugin_permission_groups_test.dart:44 | אוחדה לתוך :531: נוספו לקלט הרשאת רקע (`app.run_on_startup`) והרשאת רכיבים, הכותרת "פעולה ברקע" נבדקת בסדר הכותרות, וכל ארבע השוואות המיקום של הבדיקה הישנה נשמרו. הבדיקה שהכותרת של נושא שלא התבקש לא מוצגת נשמרה (עכשיו על "אינטרנט, קבצים ומחשב"). מוטציה: העברת `background` אחרי `general` ב-enum — :531 המקורית עוברת, הישנה :502 והמאוחדת נכשלות (וגם plugin_permission_groups_test:44). |

## בדיקות
- `test/plugins/view` + `test/plugins/models`: בסיס (upstream/dev 426c57099) 920 עברו / 0 נכשלו / 4 דולגו ← ענף 919 / 0 / 4 (‎-1 = הבדיקה שאוחדה).
- כיסוי (`--coverage` על שתי התיקיות): 14108 שורות lib מכוסות בבסיס = 14108 בענף; 0 אבדו, 0 נוספו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. שינוי רק תחת test/. תגיות issue בקובץ: 3 בבסיס = 3 בענף.

<!-- SUITE -->
