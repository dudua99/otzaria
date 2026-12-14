## מה השתנה
`test/tools/calendar/bloc/calendar_daily_times_test.dart` — 3 בדיקות חוזקו (לא הוסרה אף בדיקה). שלושתן בדקו עד כה רק שהזמנים בפורמט HH:MM, ולא שהם באמת זמני העיר שנבחרה.

| # | קומיט | בדיקה (קובץ, שם) | הקוד הנבדק — מי משתמש בו היום | למה לא בדקה כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 6c86916cb | calendar_daily_times_test.dart, 'Daily times are displayed in correct timezone for New York' | `CalendarCubit.changeCity` → `_stateForCity` → `_calculateDailyTimes` (lib/tools/calendar/bloc/calendar_cubit.dart); נקרא מ-lib/tools/calendar/widgets/calendar_times_panel.dart ומ-lib/settings/panels/calendar_settings_panel.dart | בדקה רק `isNotEmpty` ו-regexp של שעה (ועוד הדפסות) | אין (calendar_timezone_test קורא ל-changeCity אך בודק רק תזמון התראות) | חוזקה: הזמנים שווים ל-`calculateDailyTimes(התאריך הנבחר, 'ניו יורק')` והעיר הנבחרת היא ניו יורק |
| 2 | 6c86916cb | אותו קובץ, '… for Jerusalem' | כנ"ל (מצב הפתיחה) | כנ"ל | אין | חוזקה: הזמנים שווים ל-`calculateDailyTimes(התאריך הנבחר, 'ירושלים')` |
| 3 | 6c86916cb, 0847dda19 | אותו קובץ, 'Times differ between New York and Jerusalem' | כנ"ל | השם מבטיח "שונים", אבל הבדיקה עצמה אמרה בהערה שאי אפשר לטעון זאת ובדקה רק פורמט | אין | חוזקה: זמני ניו יורק אחרי `changeCity` שונים מזמני ירושלים של **אותו תאריך** |

**מוטציה** (ב-`_stateForCity`: `_calculateDailyTimes(selectedDate, 'ירושלים')` במקום `newCity`): הבדיקות הישנות עוברות (3/3); החדשות נכשלות (2/3 — ניו יורק, ו"שונים").

## בדיקות
- `test/tools/calendar/bloc`: בסיס 140 עברו, 11 דולגו, 0 נכשלו; ענף 140 עברו, 11 דולגו, 0 נכשלו. הקובץ שהשתנה הורץ 3 פעמים ברצף — 3/3 בכל ריצה.
- כיסוי: הבדיקה הישנה 'Times differ' קראה אגב-כך ל-`changeCity` לעיר שכבר נשמרה, ובכך הריצה את נתיב "אין שינוי" ב-calendar_alerts_owner.dart (שורות 435-441). הבדיקה לא טענה עליו דבר, והשורות האלה מכוסות גם ב-test/tools/calendar/services (נמדד: כולן מכוסות), כך שאין אובדן כיסוי בפרויקט.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים; השינוי ב-test/ בלבד; אין התנגשות עם upstream/dev ואין PR פתוח שנוגע בקובץ.

<!-- SUITE -->
