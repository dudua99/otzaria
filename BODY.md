## מה השתנה

ארבעה קבצים תחת `test/plugins/view/`: שתי בדיקות הוסרו ככפילות, שתי בדיקות חוזקו. בלי שינוי ב-`lib/`. קומיט "פורמט" נפרד לקובץ אחד (ל-dev הוא לא מפורמט ו-`dart format` משנה בו גם שורות שלא נגענו בהן). נקראו במלואם כל קובצי התיקייה; שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום מיותרת / לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 096f251ea | `webview_environment_holder_test.dart:18` — איפוס override מחזיר את הבדיקה להתנהגות הרגילה | `WebViewEnvironmentHolder.isRuntimeAvailable` — `plugin_tab_page.dart:1135`, `plugin_background_host.dart:233` | `completes` בלבד — עובר גם אם ה-override נשאר `false` אחרי האיפוס | אין | חוזקה: מחוץ ל-Windows נבדק `isTrue`. מוטציה: `debugOverrideRuntimeAvailable(null)` מקבע `false` — הישנה עוברת, החדשה נכשלת |
| 2 | db81b3350 | `plugin_tab_page_entrypoint_test.dart:891` — ריענון מציג שגיאה אם קובץ הכניסה עדיין חסר | ענף "קובץ נקודת הכניסה חסר" ב-`plugin_tab_page.dart:499` (רענון תוסף פיתוח) | אותה הכנה, אותו ריענון ואותה הצהרה (`textContaining('קובץ נקודת הכניסה חסר…')` + `InAppWebView` נעדר) כבר בשלב הראשון של הבדיקה המקבילה | `plugin_tab_page_entrypoint_test.dart:847` — ריענון משגיאה ממתין לקובץ ואז מציג WebView חדש (בודקת גם את המשך הזרימה) | הוסרה. הוכחה: הענף `if (!exists)` מנוטרל — הבדיקה בשורה 847 נכשלת |
| 3 | 3dc2f9c00 | `widgets/plugin_drop_zone_test.dart:102` — גרירת .otzplugin מעל האזור מציגה חיווי שחרור | `PluginDropZone` — `plugin_drop_zone.dart:124` | אותה הכנה ואותה הצהרה (`findsOneWidget` לטקסט החיווי) מופיעות בתחילת הבדיקה המקבילה | `plugin_drop_zone_test.dart:161` — סיום הגרירה מנקה את מצב האזור | הוסרה. הוכחה: טקסט החיווי ב-`plugin_drop_zone.dart:124` מוחלף — הבדיקה המקבילה נכשלת |
| 4 | ad21ecb09 | `plugin_search_field_actions_test.dart:405` — כפתור בלי when לא מאזין להגדרות ולאחסון | `PluginSearchFieldActions` — 29 שימושים ב-lib, העיקרי `find_ref_dialog.dart:1410` | הכפתור גלוי לפני ואחרי ההודעה בין אם הווידג'ט מאזין ובין אם לא | `:299`, `:350` בודקות את ההאזנה עצמה | חוזקה: `conditions.hasListeners` צריך להיות `false`. מוטציה: האזנה תמידית ל-`_conditions` — הישנה עוברת, החדשה נכשלת |

## בדיקות

- `flutter test test/plugins/view/`: בבסיס 647 עברו (4 דולגו); בענף 645 עברו (4 דולגו). ההפרש — בדיוק שתי הבדיקות שהוסרו; אפס כשלים חדשים.
- כיסוי (`--coverage` על שני הקבצים שבהם הוסרו בדיקות, בענף ובבסיס): `plugin_tab_page.dart` 338 שורות מכוסות בשניהם, `plugin_drop_zone.dart` 58 בשניהם — אין שורה שירדה.
- `dart format --set-exit-if-changed` על כל הקבצים בראש הענף: נקי.

<!-- SUITE -->
