## מה השתנה
ארבעה קבצי בדיקה בתיקייה `test/utils/` (קומיט אחד לכל קובץ):
- `toc_parser_test.dart` — הוסרה בדיקה אחת שכפולה של בדיקות ההשוואה לאורקל באותו קובץ.
- `file_hidden_utils_test.dart` — שלוש בדיקות זהות (משתנה רק סיומת הקובץ) אוחדו לבדיקה אחת.
- `copy_direct_link_test.dart` — שלוש בדיקות זהות (משתנה רק הטקסט המסומן: null / ריק / רווחים) אוחדו לבדיקה אחת.
- `external_action_dispatcher_test.dart` — שתי בדיקות על אותו URI ואותה קריאה אוחדו לבדיקה אחת שבודקת את שלושת הערכים.

סה"כ 6 מקרי בדיקה פחות; אף טענה (assert) לא אבדה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | d3bc6fd55 | `toc_parser_test.dart:205` "does not treat hash-without-space as heading" | `TocParser.parseEntriesFromContent` (`lib/utils/file/toc_parser.dart`) — 6 קוראים, למשל `book_toc_loader.dart:69`, `file_system_library_provider.dart:376` (תוכן העניינים של ספרי טקסט) | `'###בלי רווח'` אינה כותרת — אותו מסלול נבדק בבדיקה שבונה 300 סבבים של שורות מ-`'#'`/`'##'`/`'#######'`/רווח/טקסט (זרע קבוע) ומשווה לאורקל `^(#{1,6})\s+(.+?)\s*$`, ובבדיקה שמריצה כל תו ראשון לפני `'## ב'` | `toc_parser_test.dart:237` "זהה לזיהוי הקודם על שורות אקראיות (perf)", `:280` "every first code unit of a line matches the oracle (perf)" | הוסרה — כפילות. מוטציה: `\s+` → `\s*` ב-`toc_parser.dart:15` — שתי הבדיקות המקבילות נכשלות |
| 2 | e14ab90d8 | `file_hidden_utils_test.dart:35,39,43` "לא מזהה קובץ txt/pdf/docx רגיל כמוסתר" | `isHiddenOrSystem` (`lib/utils/file/file_hidden_utils.dart`) — 3 קוראים: `database_library_provider.dart`, `file_sync_service.dart`, `personal_folders_info.dart` | שלושה עותקים של אותה בדיקה שמשנים רק את הסיומת; הפונקציה בודקת את תחילת שם הקובץ (נקודה, `$`, `~$`) ולא את הסיומת | אין (אלה הן העותקים) | אוחדו לבדיקה אחת עם לולאה על שלוש הסיומות; כל קלט נשמר והסיומת מדווחת ב-reason |
| 3 | 05f9d6849 | `copy_direct_link_test.dart:220` ושתי הבאות "Property 1: 2 אפשרויות ללא טקסט מסומן / עם טקסט ריק / עם טקסט רווחים בלבד" | `buildDirectLinkSubmenuEntries` (`lib/utils/book_link_builder.dart`) — קורא אחד: `direct_link_menu_entries.dart:34` (תפריט "העתק קישור") | שלושה עותקים שמשנים רק את `selectedText` (`null` / `''` / `'   '`) ומצפים ל-2 אפשרויות | אין (אלה הן העותקים) | אוחדו לבדיקה אחת עם לולאה. מוטציה: `text.isNotEmpty` במקום `text.trim().isNotEmpty` ב-`book_link_builder.dart:124` — הבדיקה המאוחדת נכשלת על `'   '` (כמו הבדיקה הנפרדת לפני כן) |
| 4 | 6613c8527 | `external_action_dispatcher_test.dart:128` "URI עם ?index= → navigateToPositionIfReused=true" ו-`:162` "?index= without select leaves the tab with no selection" | `dispatchOpenBookAction` (`lib/utils/navigation/external_action_dispatcher.dart`) — קורא אחד: `main_window_screen.dart:1991` (פתיחת קישור `otzaria://`) | אותו URI בדיוק (`otzaria://open/book/1?index=42`), אותה קריאה ואותו אירוע; הראשונה בדקה את `navigateToPositionIfReused` והאינדקס, השנייה רק את `linkSelectedLine` | אין (אלה הן העותקים) | אוחדו לבדיקה אחת שבודקת את שלושת הערכים. מוטציה: `linkSelectedLine: initialIndex` (במקום `selectLine ? initialIndex : null`) ב-`book_open_coordinator.dart:271` — הבדיקה המאוחדת נכשלת |

## בדיקות
- `test/utils` (כל התיקייה), על הבסיס (8e7cad385): 2647 עברו, 46 דולגו, 0 נכשלו. על הענף: 2641 עברו, 46 דולגו, 0 נכשלו. ההפרש (6) הוא בדיוק מקרי הבדיקה שהוסרו/אוחדו (1 + 2 + 2 + 1).
- כל המוטציות שבטבלה הורצו: הבדיקות שנשארו נכשלות, ובלי מוטציה הכול עובר.
- כיסוי (`--coverage test/utils`): 15904 שורות lib מכוסות בבסיס וגם בענף; אין שורה שאבדה.
- `dart analyze` נקי; `dart format --set-exit-if-changed` על ארבעת הקבצים — ללא שינוי.
- שינוי רק ב-`test/`; הענף מתמזג נקי ב-dev העדכני.

<!-- SUITE -->
