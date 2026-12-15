## מה השתנה

שני קבצים תחת `test/plugins/declarative/`, בלי שינוי ב-`lib/`:
- `declarative_program_compiler_test.dart`: שתי בדיקות כמעט זהות של trigger שנדחה אוחדו ללולאה אחת. אותם שני קלטים ואותה הצהרה, ומספר הבדיקות לא השתנה.
- `declarative_plugin_host_service_test.dart`: חמש בדיקות חוזקו. במקום לבדוק רק שנרשמה שגיאה כלשהי (`hasLength(1)`), הן בודקות את קוד השגיאה המדויק.

לא הוסרה אף בדיקה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק ומי משתמש בו היום | למה כיום לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | c4b856ed6 | `declarative_program_compiler_test.dart:72` "trigger שעדיין אינו מחווט בזמן ריצה נדחה" ו-`:91` "reader.selectionChanged אינו נתמך" | `DeclarativeProgramCompiler.compile`, הענף `declarative.invalid_trigger`. קוראים: `declarative_plugin_host_service.dart:447`, `plugin_extended_validator.dart:1329` | שתי בדיקות זהות, חוץ ממחרוזת ה-trigger | זו לזו | אוחדו ללולאה על `database.sourceChanged` ו-`reader.selectionChanged` עם אותה הצהרה. שני המקרים נשמרו |
| 2 | 66e1756e0 | `declarative_plugin_host_service_test.dart:199` "סכימה פגומה נכשלת סגור ואינה מפילה סנכרון" | `DeclarativePluginHostService`. נוצר ב-`window_scope_providers.dart:298` ומשמש את `plugin_system_bloc.dart` | `expect(fixture.errors, hasLength(1))` מתקיים עם כל שגיאה | `:42` ו-`:71` כבר בודקות קוד שגיאה | נבדק הקוד `declarative.unknown_command`. מוטציה: הקוד ב-`declarative_command_registry.dart:175` הוחלף. הישנה עוברת, החדשה נכשלת |
| 3 | 66e1756e0 | `:213` "grant ישן אינו עוקף הרשאה שהוסרה מהמניפסט" | כנ"ל | כנ"ל | כנ"ל | נבדק `declarative.permission_not_declared`. מוטציה: הקוד ב-`declarative_plugin_host_service.dart:416` הוחלף. הישנה עוברת, החדשה נכשלת |
| 4 | 66e1756e0 | `:229` "פקד Host דורש reader.toolbar גם בהצהרת המניפסט" | כנ"ל | כנ"ל | כנ"ל | נבדק `declarative.permission_not_declared`. מוטציה: הקוד ב-`declarative_plugin_host_service.dart:470` הוחלף. הישנה עוברת, החדשה נכשלת |
| 5 | 66e1756e0 | `:382` "הרשאה שלא הוצהרה במניפסט חוסמת את הפעולה" | כנ"ל | כנ"ל, ולא מבחינה בין "לא הוצהרה" לבין "לא ניתנה" | `:402` | נבדק `declarative.permission_not_declared`. מוטציה: `declarative_action_compiler.dart:203` מחזיר `permission_denied`. הישנה עוברת, החדשה נכשלת |
| 6 | 66e1756e0 | `:402` "הרשאה מוצהרת אך לא מוענקת נחסמת בזמן הביצוע" | כנ"ל | כנ"ל | `:382` | נבדק `declarative.permission_denied`. מוטציה: `declarative_host_action_executor.dart:279` מחזיר `permission_not_declared`. הישנה עוברת, החדשה נכשלת |

מספרי השורות בטבלה לקוחים מ-dev.

## בדיקות

- `flutter test -j 1 test/plugins/declarative/` (12 קבצים): בענף 176 עברו, 0 נכשלו, 0 דולגו. ב-dev אותו דבר. האיחוד לא שינה את מספר הבדיקות.
- כל אחת מחמש המוטציות שבטבלה הורצה מול הבדיקה הישנה (מ-dev) ומול החדשה: הישנה עוברת, החדשה נכשלת.
- כיסוי: לא הוסרו בדיקות ולא שונו קלטים, ולכן אותן שורות ב-`lib/` מורצות.
- `dart analyze` על שני הקבצים: אין בעיות. `dart format --set-exit-if-changed`: נקי (0 שינויים).
- רק קבצים תחת `test/` השתנו. אין התנגשות עם dev, ואף PR פתוח לא נוגע בשני הקבצים.

<!-- SUITE -->
