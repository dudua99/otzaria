## test/plugins/view

### מה השתנה
קובץ אחד: `test/plugins/view/plugin_reference_resolver_wiring_test.dart` — בדיקה אחת חוזקה. לא הוסרה שום בדיקה ולא שונה קוד ב-lib/.

נקראו במלואם שלושת קובצי הבדיקה של תוספים שהשתנו ב-dev עם הסתרת ספרים בתוספים: `plugin_bridge_adapter_test` (קבוצת הספרים המוסתרים), `plugin_bridge_links_api_test` (מפרש מוסתר) — נשארו; `plugin_reference_resolver_wiring_test` — חוזקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | aa1d0c445 | `test/plugins/view/plugin_reference_resolver_wiring_test.dart:24` «מופע התוסף הקדמי ומופע הרקע משתמש ב-resolver המשותף» | החיווט `resolveVisibleReference: buildPluginReferenceResolver(findRefRepository, respectHidden: true)` ב-`lib/plugins/view/plugin_webview_host.dart:320-323` — משמש את `library.resolveRef` של התוספים (`plugin_bridge_adapter.dart:1851`), בכל תוסף קדמי ותוסף רקע | הבדיקה וידאה רק שהשורה מתחילה ב-`resolveVisibleReference: buildPluginReferenceResolver(`. בלי `respectHidden: true` הפותר מחזיר לתוספים גם ספרים שהמשתמש הסתיר — והבדיקה עדיין עברה | אין — בדיקות `test/plugins/bridge` מזריקות פותר משלהן ואינן עוברות דרך `plugin_webview_host.dart` | חוזקה: נבדק החיווט כולו (`findRefRepository` + `respectHidden: true`). מוטציה: הסרת `respectHidden: true,` (`plugin_webview_host.dart:322`) — הבדיקה הישנה וכל `test/plugins/view` ו-`test/plugins/bridge` עוברות; החדשה נכשלת |

### בדיקות
- `test/plugins/view` על upstream/dev aa70ad07f, בלי השינוי מול עם השינוי: עברו 731 / דולגו 4 / 0 נכשלו = 731 / 4 / 0 (אותו מספר — רק הוחלפה בדיקה בתוך בדיקה קיימת).
- כיסוי (`--coverage test/plugins/view`): 13986 שורות מכוסות → 13994, אף שורה לא אבדה (הבדיקה קוראת קובצי מקור ואינה מריצה קוד ב-lib/).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי.
- רק test/ השתנה (‎+7 −1); אף PR פתוח לא נוגע בקובץ; לא הוסרו שורות עם תג issue.

<!-- SUITE -->
