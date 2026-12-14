## מה השתנה
בקובץ `test/plugins/bridge/plugin_bridge_calendar_test.dart` חוזקה בדיקה אחת. לא הוסרו בדיקות. נסקרו התיקייה `test/plugins/bridge` וקבצים נוספים בתיקיות התוספים, וכל שאר הבדיקות שנסקרו נשארו כמו שהן.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b56e6c1db | `plugin_bridge_calendar_test.dart`: computes daily times for a city off the calling isolate | `calendar.getDailyTimes` ב-`plugin_bridge_adapter.dart`: ה-API שתוספים קוראים לו (קריאה אחת ל-`calculateDailyTimesInBackground`) | `expect(times, isNotEmpty)` עוברת גם אם מוחזרים הזמנים של עיר אחרת או של תאריך אחר | `test/tools/calendar/helpers/zmanim_background_test.dart` בודקת את החישוב עצמו, אבל לא את העברת העיר מהגשר | חוזקה: בודקת שבירושלים ב-15.6.2026 הנץ הוא בשעה 05 והשקיעה בשעה 19, ושיש מפתחות sunrise, sunset ו-chatzos. מוטציה: העברת 'ניו יורק' במקום העיר ל-`calculateDailyTimesInBackground`. הישנה עוברת, והחדשה נכשלת (Expected '19', Actual '20') |

## בדיקות
- `test/plugins/bridge`: בענף 1064 עוברות / 1 דולגה / 1 נכשלה; בבסיס (dev) אותם מספרים בדיוק. הכשל היחיד ("כשל באמצע הכתיבה אינו פוגע בקובץ הקיים" ב-`plugin_bridge_adapter_test.dart`) קיים גם בבסיס, ונובע מהרצת הבדיקות כמשתמש root בסביבת הבדיקה.
- הבדיקה המחוזקת עוברת באזורי הזמן UTC, America/New_York, Asia/Tokyo ו-Asia/Jerusalem. התוצאה לא תלויה באזור הזמן של המכונה.
- כיסוי (`--coverage` על התיקייה): בבסיס 22334 שורות lib מכוסות, בענף 22340. בבסיס כוסו שתי שורות נפילה ב-`lib/core/app_paths.dart` (תיקיית מסדים לא כתיבה) שלא כוסו בענף. זה תלוי בסביבה: השינוי מוסיף רק בדיקות תוצאה לאותה בדיקה ולא משנה את הקוד שרץ.
- `dart analyze` ו-`dart format --set-exit-if-changed` נקיים. נגעו רק בקובץ אחד תחת `test/`. אף PR פתוח לא נוגע בקובץ, והמיזוג מול dev נקי.
<!-- SUITE -->
