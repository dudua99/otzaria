## מה השתנה
בקובץ `test/tabs/models/tool_tab_test.dart` אוחדו שתי בדיקות שכפול (clone) של `ToolTab` לאחת. הבדיקה "clone מחזיר מופע נפרד" הוסרה והבדיקה היחידה שלה שלא קיימת במקום אחר (`isPinned` נשמר בשכפול) הועברה לבדיקה "clone מייצר instanceId חדש ומשמר allowMultipleInstances".

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה כפולה | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1 | 501aa98a8 | `tool_tab_test.dart` — clone מחזיר מופע נפרד | `ToolTab.clone` (lib/tabs/models/tool_tab.dart:144), נקרא משכפול שולחן עבודה/שחזור טאב | `identical(cloned, tab) == false` ו-toolId כבר נבדקים; ו-instanceId חדש גורר מופע נפרד | `test/tabs/models/tab_clone_independence_test.dart:54` (ToolTab) | אוחדה. מוטציה: הסרת `isPinned: isPinned` מ-clone → הבדיקה המאוחדת נכשלת (`clone מייצר instanceId חדש…`), הישנה הייתה נכשלת גם היא, כלומר לא אבדה כיסוי |

## בדיקות
- הקבצים `tool_tab_test.dart` ו-`tab_clone_independence_test.dart` רצים ירוק בענף: 35 עברו, 0 נכשלו (בבסיס: 36, ההפרש הוא הבדיקה שאוחדה).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקיים.
- ה-diff מול dev: קובץ בדיקות אחד בלבד.

<!-- SUITE -->
