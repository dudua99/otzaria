## מה השתנה
`test/tools/calendar/dialogs/calendar_dialogs_test.dart`: בדיקה חלשה אחת חוזקה. מספר הבדיקות לא השתנה, ואין שינוי ב-lib.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק ומי משתמש בו היום | למה היא לא בדקה | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b05645d9d | calendar_dialogs_test.dart:102 (לפני כן "jump to date defaults to the active date") | `JumpToDatePanel` (lib/tools/calendar/dialogs/jump_to_date_dialog.dart). הקורא היחיד: חלון "מעבר לתאריך" ב-calendar_top_bar.dart:462 | הבדיקה אישרה ש-`selectedDate == initialDate`, אבל את הערך קבע הקולבק של הבדיקה עצמה (`selectedDate ??= initialDate`). בפועל נבדק רק ש"פתח" קורא ל-onConfirm, וכפתור "ביטול" לא נבדק בכלל | ברירת המחדל לתאריך הפעיל נקבעת בסרגל העליון (`_pendingJumpDate = selectedGregorianDate`), ונבדקת ב-test/tools/calendar/widgets/calendar_jump_popover_test.dart:123 ו-:155: הבורר נפתח על התאריך הנבחר, שאינו היום, ו-Enter קופץ אליו | חוזקה. עכשיו "ביטול" קורא רק ל-onCancel, "פתח" קורא רק ל-onConfirm, ו-onDateChanged לא נקרא. מוטציה: כפתור "ביטול" מחובר ל-`widget.onConfirm`. הבדיקה הישנה עוברת, והחדשה נכשלת |

## קוד מת (לא שונה ב-PR הזה)
לא נמצא.

## בדיקות
- `test/tools/calendar/dialogs/` (6 קבצים, `tool/flutter_test_in_ram.sh -j 1`):
  - בסיס (upstream/dev): 60 עברו, 0 נכשלו.
  - ענף: 60 עברו, 0 נכשלו.
  - בקובץ שהשתנה: 21 בדיקות לפני ו-21 אחרי.
- כיסוי (`--coverage` על התיקייה): אף שורה ב-lib שהייתה מכוסה בבסיס לא נהייתה לא מכוסה בענף.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. רק קובץ אחד תחת test/ השתנה, ואין תגיות issue בשורות שהוסרו.

<!-- SUITE -->
