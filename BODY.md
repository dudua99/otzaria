## מה השתנה

שני קבצים תחת `test/plugins/models/` — ארבע בדיקות חוזקו (בלי הסרות, בלי שינוי ב-`lib/`). כל קובצי התיקייה נקראו במלואם; שאר הבדיקות נשארו.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | bf314449b | `plugin_book_identity_test.dart:20` — source מבדיל בין IDs חופפים | `PluginBookIdentity.keyOf` — אין קורא ב-`lib/` (ראו "קוד מת") | `expect(keyOf(libraryBook), isNot(userBook))` משווה record ל-`TextBook` ולכן תמיד אמת | אין | חוזקה: `keyOf` מול `keyOf`. מוטציה: `source: "library"` קבוע ב-`keyOf` — הישנה עוברת, החדשה נכשלת |
| 2 | 5b7c7f7eb | `plugin_network_allowlist_test.dart` — "מתיר URL מהרשימה ותתי-נתיביו" | `matchingNetworkAllowlistPrefix` — קורא עיקרי `plugin_network_access_resolver.dart:78` | `isNotNull` בלבד; הערך המוחזר (הקידומת שהותאמה) ידוע | אין | חוזקה: `equals(allowlist[i])`. מוטציה: החזרת `"x"` בשורות 191-193 בפונקציה — הישנה עוברת, החדשה נכשלת |
| 3 | 5b7c7f7eb | שם — "host חשוף מתיר כל פורט/נתיב על אותו host" ו"URL מלא עם פורט מתיר רק את אותו פורט" | `matchingLoopbackPrefix` — קורא עיקרי `plugin_network_access_resolver.dart:74` | אותו `isNotNull` | אין | חוזקה: הערך המדויק. מוטציה: `return "x"` בשתי נקודות ההחזרה — הישנות עוברות, החדשות נכשלות |
| 4 | 5b7c7f7eb | שם — "matchingLoopbackPrefix: host חשוף נועל לכתובת המדויקת" | כנ"ל | אותו `isNotNull` | אין | חוזקה כנ"ל, אותה מוטציה |

## קוד מת (לא שונה ב-PR הזה)

- `PluginBookIdentity.keyOf` והטיפוס `PluginBookIdentityKey` — `git grep` ב-`lib/` מראה רק את ההגדרה; `uidOf` משתמש ב-`BookIdentity.keyOf`. נבדק רק בבדיקה #1 ובשתי בדיקות ב-`test/external_catalog/external_catalog_repository_test.dart`.

## בדיקות

- `flutter test -j 1 test/plugins/models/`: בענף 211 עברו, 0 נכשלו. ב-dev ‏(8e7cad385) ‏211 עברו, 0 נכשלו. לא נוספו ולא הוסרו בדיקות.
- מוטציות, בדיקה ישנה מול חדשה:
  - `keyOf` מחזיר `source: 'library'` קבוע: הישנה עוברת (8/8), החדשה נכשלת (7 עוברות, 1 נכשלת).
  - `matchingNetworkAllowlistPrefix` מחזירה `'x'` בשורות 191–193: הישנה עוברת (21/21), החדשה נכשלת (20 עוברות, 1 נכשלת).
  - `matchingLoopbackPrefix` מחזירה `'x'` בשתי נקודות ההחזרה: הישנה עוברת (21/21), החדשה נכשלת (18 עוברות, 3 נכשלות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקי.
- `git merge-tree` מול dev הנוכחי נקי. אף PR פתוח לא נוגע בקבצים.

<!-- SUITE -->
