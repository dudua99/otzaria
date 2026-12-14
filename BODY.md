## מה השתנה
חוזקו שש בדיקות חלשות בשני קבצים בתיקיית `test/plugins/services/` (לא הוסרה אף בדיקה, לא שונה קוד ייצור):
- `plugin_asset_scheme_test.dart` — שלוש בדיקות של `resolvePluginAssetFile`.
- `context_menu_registry_test.dart` — שלוש בדיקות של `action` דקלרטיבי בפריט תפריט הקשר.

נבדקו כל קבצי התיקייה (כ-110 קבצים, כ-1,800 בדיקות); כל השאר נשארו כפי שהן.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | d36987040 | plugin_asset_scheme_test.dart — 'קובץ בשורש התוסף מוגש' | resolvePluginAssetFile — מוגש ל-WebView של תוספים (plugin_asset_scheme.dart, קורא יחיד) | `expect(file, isNotNull)` + basename בלבד | אין | נבדק הנתיב המלא של הקובץ |
| 2 | d36987040 | 'קובץ בתת-תיקייה מוגש' | כנ"ל | `isNotNull` בלבד — כל קובץ שיוחזר יעבור | אין | נבדק `root/assets/app.js` |
| 3 | d36987040 | 'נתיב מקודד מפוענח' | כנ"ל | `isNotNull` בלבד | אין | נבדק `root/a b.js`. מוטציה: `existsSync() ? File(root/index.html) : null` — הישנות עוברות (15/15), החדשות נכשלות (2) |
| 4 | 4cbb94f41 | context_menu_registry_test.dart — 'פריט עם action תקין נרשם ונשמר ב-toJson' | ContextMenuRegistry._parseAction — נטען מהתוספים בעת רישום פריט | `isNotNull` והשוואה של הערך לעצמו | אין | נבדק שווה לפעולה שנרשמה |
| 5 | 4cbb94f41 | 'action מותר גם על ילד של submenu' | כנ"ל | `isNotNull` בלבד | אין | נבדק שווה לפעולה שנרשמה |
| 6 | 4cbb94f41 | 'localService.post עם $storage נרשם…' | כנ"ל | `isNotNull` בלבד | אין | נבדק `type == localService.post`. מוטציה: _parseAction מחזיר פעולה קבועה אחרת — הישנות עוברות (41/41), החדשות נכשלות (3) |

## בדיקות
- תיקיית `test/plugins/services` בענף: 2263 עברו, 12 דולגו, 0 נכשלו (מספר הבדיקות זהה לבסיס — לא הוסרו בדיקות). בהרצה אחת נכשלה בדיקה בקובץ שלא נגענו בו (webview2_creation_diagnostics_test) והיא עוברת בהרצה חוזרת ובבסיס — לא קשורה.
- כיסוי: לא נמדד; לא הוסרו שורות הרצה, רק הוחמרו אסרציות.
- `dart analyze` נקי, `dart format --set-exit-if-changed` נקי על שני הקבצים. ה-diff מול dev: שני קבצי test/ בלבד.

<!-- SUITE -->
