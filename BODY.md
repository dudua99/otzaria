## מה השתנה

שני קבצים תחת `test/plugins/declarative/`: שתי בדיקות כמעט זהות אוחדו ללולאה (אותם קלטים והצהרות, אותו מספר בדיקות), וארבע בדיקות חוזקו. בלי שינוי ב-`lib/`. נקראו במלואם כל קובצי התיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | c4b856ed6 | `declarative_program_compiler_test.dart:72` "trigger שעדיין אינו מחווט בזמן ריצה נדחה" ו-`:91` "reader.selectionChanged אינו נתמך" | `DeclarativeProgramCompiler.compile` — הענף `declarative.invalid_trigger` (שורה 66), קורא עיקרי המארח | שתי בדיקות זהות פרט למחרוזת ה-trigger | זו לזו | אוחדו: לולאה על `database.sourceChanged` ו-`reader.selectionChanged`, אותה הצהרה; שני המקרים נשמרו |
| 2 | 66e1756e0 | `declarative_plugin_host_service_test.dart:199` סכימה פגומה נכשלת סגור | `DeclarativePluginHostService` — `plugin_system_bloc.dart` | `expect(fixture.errors, hasLength(1))` — כל שגיאה מספקת | `:42`,`:71` בודקות את הקוד | נבדק קוד `declarative.unknown_command` |
| 3 | 66e1756e0 | `:213` grant ישן אינו עוקף הרשאה שהוסרה מהמניפסט | כנ"ל | אותו | כנ"ל | נבדק `declarative.permission_not_declared` |
| 4 | 66e1756e0 | `:229` פקד Host דורש reader.toolbar | כנ"ל | אותו | כנ"ל | `declarative.permission_not_declared` |
| 5 | 66e1756e0 | `:382` הרשאה שלא הוצהרה במניפסט חוסמת את הפעולה | כנ"ל | אותו (לא מבחין בין "לא הוצהרה" ל"לא ניתנה") | `:402` | `declarative.permission_not_declared` |
| 6 | 66e1756e0 | `:402` הרשאה מוצהרת אך לא מוענקת נחסמת בזמן הביצוע | כנ"ל | אותו | `:382` | `declarative.permission_denied`. מוטציה לשורות 2-6: קודי השגיאה בקוד המארח מוחלפים — הישנות עוברות, החדשות נכשלות |

## בדיקות

- `flutter test test/plugins/declarative/`: בענף ובבסיס 176 עברו, 0 נכשלו (האיחוד לא שינה את מספר הבדיקות).
- לא הוסרו בדיקות, ולכן לא ירד כיסוי. `dart format`: נקי.

<!-- SUITE -->
