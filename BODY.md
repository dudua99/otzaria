## מה השתנה

קובץ אחד: `test/plugins/storage/plugin_system_database_migration_test.dart` — שתי בדיקות הוסרו ככפילות, ושלוש בדיקות כמעט זהות אוחדו ללולאה אחת (אותן הצהרות, אותו מספר בדיקות). בלי שינוי ב-`lib/`. נקראו במלואם כל קובצי התיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום מיותרת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | fbfb972cf | `:89` adds pinned_to_nav_rail column when missing on legacy schema | `PluginSystemDatabase.ensureSchemaUpgrades` — נקרא בפתיחת מסד התוספים (`plugin_system_database.dart:122`) | בודקת רק שהעמודה נעדרת ואז קיימת | `:203` both pinned_to_nav_rail and user_order added together when both are missing — בודקת את שתי העמודות | הוסרה. מוכחה: שם העמודה ב-ALTER (שורה 225) משתנה — הבדיקה המשותפת נכשלת |
| 2 | fbfb972cf | `:154` adds user_order column when missing on legacy schema | כנ"ל | כנ"ל | `:203` | הוסרה. מוכחה: שם העמודה ב-ALTER (שורה 231) משתנה — הבדיקה המשותפת נכשלת |
| 3 | ed2514451 | `:113`, `:185`, `:235` — שלוש בדיקות "migration is idempotent" | כנ"ל | זהות פרט לשם העמודה; כל ALTER לא-מוגן מפיל את שלושתן | זו לזו | אוחדו ללולאה על שלוש העמודות, אותן הצהרות (`returnsNormally` ועמודה אחת בדיוק). מוכח: הסרת ההגנה בכל אחת מהעמודות מפילה את הלולאה |

## בדיקות

- `flutter test test/plugins/storage/`: בבסיס 130 עברו; בענף 128 עברו; ההפרש בדיוק שתי הבדיקות שהוסרו; אפס כשלים.
- כיסוי (`--coverage` על קובץ הבדיקה, בענף ובבסיס): 0 שורות ב-`lib/` שכוסו בבסיס ואינן מכוסות בענף.
- `dart format --set-exit-if-changed`: נקי.

<!-- SUITE -->
