## מה השתנה

שלושה קבצים תחת `test/plugins/bridge/` — שבע בדיקות חוזקו (בלי הסרות, בלי שינוי ב-`lib/`). שני קומיטי "פורמט" נפרדים: ל-dev אין פורמט תקין בשני הקבצים, ו-`dart format` משנה בהם גם שורות שלא נגענו בהן. נקראו במלואם כל 31 קובצי התיקייה; שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | dedb7a37c | `plugin_bridge_adapter_test.dart:660` — rejects incomplete location coordinates | `calendar.getDailyTimes` — רק באדפטר (שורה 8020) | `throwsA(isA<Exception>())` — כל חריגה מספקת | אין | נבדקים קוד `error.invalid_params` וההודעה. מוטציה: הודעת החריגה → `'x'` — הישנה עוברת, החדשה נכשלת |
| 2 | dedb7a37c | שם:2498 — זורק כש-bookId חסר | `library.getBookContent` (שורה 1964) | אותו matcher, וה-`expect` לא הומתן (`await`) | אין | הומתן + נבדק `error.not_found`; אותה מוטציה |
| 3 | dedb7a37c | שם:3154 — קלט שאינו מערך או גדול מדי — נדחה | `library.resolveCategoryPaths` (שורה 1943) | שתי קריאות עם `isA<Exception>` ללא await | אין | `await expectLater` + `error.invalid_params` / `ids must be an array`; אותה מוטציה |
| 4 | dedb7a37c | שם:5829 — בלי openPlugin נדחה גם כשהתוסף מצהיר על מופעים | `ContextMenuRegistry` (context_menu_registry.dart:249) | אותו matcher | אין | נבדק `error.invalid_params` + `openPlugin`; מוטציה: ההודעה → `'x'` |
| 5 | dedb7a37c | שם:7554 — מצב לא-מקוון עם תור כבוי → חריגה | `PluginReportService` (plugin_report_service.dart:142) | אותו matcher | אין | נבדק `offline`; מוטציה: ההודעה → `'x'` |
| 6 | 17d5d22e1 | `plugin_bridge_book_details_api_test.dart:177` — מחזיר את שדות "אודות הספר" ואת הזהות המלאה | `PluginBookIdentity.toJsonWithUid` (42 שימושי `uidOf` ב-lib) | `expect(result['bookUid'], isNotNull)` | אין | הושווה ל-`PluginBookIdentity.uidOf(book)`. מוטציה: `bookUid` קבוע `'x'` — הישנה עוברת, החדשה נכשלת |
| 7 | 4ce866ac9 | `plugin_bridge_permission_table_test.dart:156` — כל ערך בטבלה הוא הרשאה מוכרת או הסמן המפורש | `PluginBridgeHandler.methodPermissions` — `_handleRpc` (plugin_bridge_handler.dart:323) | שם הבדיקה מבטיח בדיקת חברות, אך הלולאה רק `isNotEmpty` | `:122` מנגדת מול הוולידטור אך מדלגת על `network.*` | נבדק `noManifestPermission` או `pluginValidPermissions.contains`. מוטציה: רישום `app.getInfo` → `bogus.perm` — הישנה עוברת, החדשה נכשלת |

## בדיקות

- `flutter test test/plugins/bridge/` בענף ובבסיס: 1100 עברו, 1 דולגה, 1 נכשלה — זהה בשניהם. הכישלון הקיים (`כשל באמצע הכתיבה אינו פוגע בקובץ הקיים`) נובע מהרצה כ-root (`chmod 555` אינו חוסם כתיבה) ואינו קשור לשינוי.
- לא הוסרו בדיקות ולכן לא ירד כיסוי (רק הידוק assertions).
- `dart format --set-exit-if-changed` נקי על כל הקבצים בראש הענף.

<!-- SUITE -->
