## מה נבדק
`test/tools/calendar/bloc/calendar_daily_times_test.dart` — 3 בדיקות, כולן חיזוק (FIX-WEAK).

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1-3 | 6c86916cb | calendar_daily_times_test.dart: 'Daily times … New York', '… Jerusalem', 'Times differ between New York and Jerusalem' | `CalendarCubit.changeCity` / `_calculateDailyTimes` — lib/tools/calendar/bloc/calendar_cubit.dart (נקרא מ-UI הלוח) | שלושתן בדקו רק regexp של פורמט HH:MM (והדפסות); הבדיקה השלישית טענה "שונים" ואמרה בהערה "אי אפשר לטעון שונים". אף אחת לא בדקה שהזמנים הם של העיר שנבחרה | אין (calendar_cubit_test לא קורא ל-changeCity; calendar_timezone_test בודק תזמון התראות) | הזמנים שווים ל-`calculateDailyTimes(תאריך, עיר)`, ומפת ניו יורק שונה ממפת ירושלים. **מוטציה:** ב-`_stateForCity` — `dailyTimes: _calculateDailyTimes(selectedDate, 'ירושלים')` במקום newCity → הישנות עוברות (3/3), החדשות נכשלות (2/3) |

## בדיקות
- `test/tools/calendar/bloc`: בסיס 140 עברו (11 דולגו); ענף 140 עברו (11 דולגו); 0 נכשלו.
- כיסוי: בענף אבד כיסוי לשורות 435-441 של calendar_alerts_owner.dart (נתיב "אין שינוי" ב-`_applyState`, שהורץ אגב-כך כש'Times differ' קרא ל-changeCity לעיר שכבר נשמרה). השורות מכוסות עדיין ע"י test/tools/calendar/services (נמדד: כל 435-441 מכוסות שם), ולכן אין אובדן כיסוי בפרויקט.
- analyze/format נקיים; שינוי ב-test/ בלבד.

<!-- SUITE -->
