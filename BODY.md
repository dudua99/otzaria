## מה השתנה

שבעה קבצי בדיקה ב-`test/tools/calendar/widgets/` הגדירו כל אחד לעצמו עותק של אותם שירותים מזויפים: שירות התראות, Google Calendar, ובשני קבצים גם מאגר הגדרות בזיכרון. העותקים נמחקו, וכל הקבצים משתמשים עכשיו בקובץ העזר המשותף `test/tools/calendar/support/calendar_cubit_fakes.dart`. הוא כבר הכיל את `FakeNotificationService` ואת `FakeGoogleCalendarService`, ונוספו לו שני מזויפים: `DeniedPermissionsNotificationService` ו-`InMemoryCalendarSettingsRepository`.

אף בדיקה לא נוספה, הוסרה או שונתה. ההבדל היחיד בקבצי הבדיקה הוא השורות שיוצרות את המזויפים. 74 שורות נוספו ו-429 הוסרו, הכול תחת `test/`.

| # | קומיט | קובץ | מה היה כפול | בדיקה מקבילה / מקור משותף | פעולה |
|---|---|---|---|---|---|
| 1 | 5988695d2 | `support/calendar_cubit_fakes.dart` | — | — | נוספו `DeniedPermissionsNotificationService` (`checkPermissions()` מחזיר false) ו-`InMemoryCalendarSettingsRepository` (ברירות המחדל של לוח השנה, בלי אירועים ובלי Google). הם זהים לעותקים שהיו בשני קבצי האירועים |
| 2 | 2ee978ca3 | `widgets/day_cell_shared_calendar_test.dart` | `_FakeNotificationService`, `_FakeGoogleCalendarService`, זהים לאלה שבקובץ העזר | `FakeNotificationService`, `FakeGoogleCalendarService` | אוחדה: שימוש בקובץ העזר |
| 3 | d888a7760 | `widgets/calendar_widget_reset_on_close_test.dart` | כנ"ל | כנ"ל | אוחדה |
| 4 | 786890c60 | `widgets/calendar_widget_focus_test.dart` | כנ"ל | כנ"ל | אוחדה |
| 5 | 6faa005c3 | `widgets/calendar_month_keys_test.dart` | כנ"ל | כנ"ל | אוחדה |
| 6 | d9505b5de | `widgets/calendar_main_panel_swipe_test.dart` | כנ"ל | כנ"ל | אוחדה |
| 7 | fbf452b83 | `widgets/calendar_events_upcoming_test.dart` | שירות התראות בלי הרשאות, Google מזויף ומאגר הגדרות בזיכרון | `DeniedPermissionsNotificationService`, `FakeGoogleCalendarService`, `InMemoryCalendarSettingsRepository` | אוחדה |
| 8 | 09cf4a41b | `widgets/calendar_events_order_test.dart` | כנ"ל | כנ"ל | אוחדה |

הקוד הנבדק לא השתנה: אותו `CalendarCubit` נבנה עם מזויפים שמתנהגים בדיוק כמו העותקים שהוסרו.

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- 7 הקבצים ששונו: לפני (`dev`) 48 עברו, אחרי 48 עברו, 0 נכשלו.
- כל `test/tools/calendar/`: לפני 599 עברו, 12 דולגו, 0 נכשלו. אחרי: 599 / 12 / 0. גם על `dev` העדכני: 599 / 12 / 0.
- כיסוי (`flutter test --coverage` על 7 הקבצים, לפני ואחרי): זהה, 5675 שורות מכוסות ב-1758 קבצי `lib/`.
- `dart analyze` ו-`dart format --set-exit-if-changed` על 8 הקבצים: נקיים. אין תגיות issue בשורות שהוסרו.

<!-- SUITE -->
