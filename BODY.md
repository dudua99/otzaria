## מה השתנה
בקובץ `test/plugins/bridge/plugin_bridge_calendar_test.dart` חוזקה בדיקה אחת. לא הוסרו בדיקות. נבדקו תיקיית `test/plugins/bridge` ועוד קבצים בתיקיות התוספים; כל שאר הבדיקות שנסקרו נשארו.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b56e6c1db | `plugin_bridge_calendar_test.dart`: computes daily times for a city off the calling isolate | `calendar.getDailyTimes` ב-`plugin_bridge_adapter.dart` — ה-API שתוספים קוראים לו (קריאה אחת ל-`calculateDailyTimesInBackground`) | `expect(times, isNotEmpty)` — עוברת גם אם מוחזרים זמנים של עיר או תאריך אחרים | אין | חוזקה: בודקת שהנץ בירושלים ב-15.6.2026 הוא 05:xx והשקיעה 19:xx ושקיימים המפתחות sunrise, sunset, chatzos. מוטציה: העברת 'ניו יורק' במקום העיר ל-`calculateDailyTimesInBackground` — הבדיקה הישנה עוברת, החדשה נכשלת |

## בדיקות
- `test/plugins/bridge` על הענף: +1064, דילוג 1, כשל 1. על הבסיס (upstream/dev): בדיוק אותם מספרים; הכשל היחיד (`plugin_bridge_adapter_test.dart` — "כשל באמצע הכתיבה אינו פוגע בקובץ הקיים") קיים גם בבסיס ונובע מהרצה כמשתמש root בסביבת הבדיקה.
- נוספו הצהרות בלבד, לכן הכיסוי לא יורד; לא הורץ כיסוי נפרד.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקובץ: נקי. נגעו רק בקובץ תחת test/.

<!-- SUITE -->
