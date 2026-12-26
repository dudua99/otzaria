## test/plugins (storage, models, declarative)

### מה השתנה
קובץ אחד: `test/plugins/storage/plugin_system_database_migration_test.dart` — בדיקה אחת הוסרה כי שתי בדיקות אחרות בקובץ מריצות את אותה מיגרציה על אותה סכמה ישנה וקוראות את העמודות עם הערך המדויק.

נקראו במלואן כל הבדיקות ב-4 קבצים (‏כ-60 מקרים): `plugin_system_database_install_test`, `plugin_install_decision_test`, `declarative_program_compiler_test`, `plugin_system_database_migration_test`. כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 8b3ed9632 | `plugin_system_database_migration_test.dart:145` «both pinned_to_nav_rail and user_order added together when both are missing» | `PluginSystemDatabase.ensureSchemaUpgrades` (‏`lib/plugins/storage/plugin_system_database.dart:236`) — שדרוג הסכמה בפתיחת מסד התוספים | בודקת רק ששתי העמודות קיימות אחרי המיגרציה על הסכמה הישנה. שתי בדיקות אחרות מריצות את אותה מיגרציה על אותה סכמה וקוראות את העמודות עם הערך המדויק — הקריאה נכשלת אם עמודה חסרה. | «existing rows get default value 0 (off) for new column» (:89) ו«existing rows get NULL for user_order column» (:123) | הוסרה. מוטציה: מחיקת ה-ALTER של `pinned_to_nav_rail` — :89, :104 ובדיקת האידמפוטנטיות נכשלות; מחיקת ה-ALTER של `user_order` — :123 ובדיקת האידמפוטנטיות נכשלות. |

### בדיקות
- `test/plugins/storage`: בסיס (upstream/dev f742cba60) ‏136 עברו / 0 נכשלו / 0 דולגו ← ענף 135 / 0 / 0 (‏-1 = הבדיקה שהוסרה).
- כיסוי (`--coverage test/plugins/storage`): 0 שורות שהיו מכוסות בבסיס איבדו כיסוי בענף (ב-`plugin_system_database.dart` הכיסוי זהה).
- בדיקה בלתי תלויה: הבדיקה שהוסרה נקראה מול שתי המקבילות, ושלוש מוטציות ב-`ensureSchemaUpgrades` הורצו — בלי ה-ALTER של `pinned_to_nav_rail`, בלי ה-ALTER של `user_order`, ו-`user_order` שנוסף רק כשעמודת `pinned_to_nav_rail` כבר הייתה (כאילו `else if`) — בכל אחת בדיקה שנשארה נכשלת.
- המוטציות הורצו ב-worktree נפרד של upstream/dev והקוד שוחזר.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ — נקיים. רק קבצים תחת `test/` השתנו; אף אחד מ-28 ה-PR הפתוחים לא נוגע בקובץ.

<!-- SUITE -->
