## test/tools/calendar/

### מה השתנה
נבדקו 5 קובצי בדיקה ו-26 קובצי עזר שנוספו ל-`test/tools/`, `test/support/` ו-`test/unit/` מאז הסבב הקודם (כ-75 בדיקות). שלוש בדיקות חוזקו בשני קבצים של הדפסת לוח השנה; כל השאר נשארו (כל קובצי העזר בשימוש). אף בדיקה לא הוסרה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | a55af9b48 | `test/tools/calendar/helpers/calendar_print_layouts_test.dart:115` "הדפסת יום מתוך לוח שבועי: עמוד אחד לכל יום" | `createCalendarPdf` (`lib/tools/calendar/helpers/calendar_print_helpers.dart:53`), נקרא ממסך הלוח בהדפסה (`calendar_screen.dart:865`) | בדקה רק 3 עמודים והמילה "רביעי" — שלושה עמודי שבוע עונים על שני התנאים | אין בדיקה שמדפיסה יום מתוך לוח שבועי | חוזקה: נבדקים גם התאריכים 16/9, 17/9 ו-18/9/2026 של שלושת הימים. מוטציה: `_addWeekPages` במקום `_addDayPages` בהדפסת יום — הישנה עוברת, החדשה נכשלת ("13/9/2026 - 19/9/2026") |
| 2 | a55af9b48 | `test/tools/calendar/helpers/calendar_print_layouts_test.dart:139` "בלי תצוגה מפורשת מודפסת התצוגה של הלוח" | אותו `createCalendarPdf`: בלי `view` מודפסת תצוגת הלוח | בדקה רק 2 עמודים — גם שני עמודי חודש עונים על כך | אין | חוזקה: הטקסט המודפס זהה להדפסה מפורשת של יום. מוטציה: `view ?? CalendarPrintView.month` — הישנה עוברת, החדשה נכשלת |
| 3 | f215808dc | `test/tools/calendar/dialogs/calendar_print_dialog_options_test.dart:143` "מתג זמני היום כבוי כברירת מחדל והטקסט משתנה" | `defaultPrintedZmanim` (`lib/tools/calendar/helpers/calendar_print_options.dart:16`), דרך דיאלוג ההדפסה (`calendar_print_dialog.dart:59`) | אחרי הדלקת המתג בדקה רק שנבחר זמן כלשהו (`isNotEmpty`), אף שבשבוע בלי בחירה שמורה הערך ידוע: זריחה ושקיעה | `calendar_print_dialog_options_test.dart:161` ו-`:200` בודקות את אותו ערך בתרחישים אחרים (מעבר מחודש, שמירה מושהית) | חוזקה: `{'sunrise', 'sunset'}`. מוטציה: ברירת המחדל של שבוע `{'sunrise'}` בלבד — הישנה עוברת, החדשה נכשלת |

### בדיקות
- `test/tools/calendar/helpers/` + `test/tools/calendar/dialogs/` (17 קבצים): בסיס `upstream/dev` 8e3de824c — 300 עברו / 0 נכשלו / 0 דולגו; הענף — 300 / 0 / 0.
- כיסוי (`--coverage` על שני הקבצים, בסיס מול ענף): 0 שורות אבדו, 0 נוספו.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקיים.
- השינוי רק תחת `test/`.

<!-- SUITE -->
