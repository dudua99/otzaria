## מה השתנה

איחוד בדיקות חוזרות (8). קבצים: 8 קבצים תחת test/tools/calendar/ (widgets, support).

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא מיותרת / לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | ראו היסטוריית הענף | calendar_main_panel_swipe, calendar_month_keys, calendar_widget_focus, calendar_widget_reset_on_close, day_cell_shared_calendar, calendar_events_upcoming, calendar_events_order (widgets/) | test/tools/calendar/support/calendar_cubit_fakes.dart | בכל קובץ הוגדרו מחדש שירותי התראות/יומן מזויפים זהים לאלה שבקובץ העזר המשותף | קובץ העזר המשותף | איחוד: שימוש בקובץ העזר; נוספו אליו שני מזויפים (הרשאות נדחו, מאגר הגדרות בזיכרון). מספר הבדיקות לא השתנה |

## קוד מת (לא שונה ב-PR הזה)

לא נמצא.

## בדיקות

- ספירת בדיקות בקבצים שנגעו: בסיס → ענף: 48 → 48.
- `dart analyze` על הקבצים: ללא בעיות. `dart format --set-exit-if-changed`: נקי.
- ההבדל מול הבסיס נוגע רק בקבצים תחת test/.
- לא נמצאו בקבצים שנגעו תגיות מספר-בעיה שהוסרו.
- לא הורצה כיסוי קוד מלא.

<!-- SUITE -->
