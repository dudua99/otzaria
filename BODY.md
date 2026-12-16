## מה השתנה
`test/widgets/navigation/responsive_action_bar_overflow_order_test.dart`: חוזקו ארבע בדיקות בקבוצה "LIFO restore order" (ללא שינוי בקוד היישום). אף בדיקה לא הוסרה, ומספר הבדיקות בקובץ לא השתנה (17).

שלוש מהן (:367, :412, :545) הריצו **בדיוק** את הקלט של `'both zoom buttons move to overflow together and search is restored'` (:251) — search/zoomOut/zoomIn/viewMode ברוחב 40, `maxWidth: 120` — עם הנחות חלשות ממנה (`containsAll`/`contains`). בקלט הזה התוצאה זהה גם כשהסדר שהשם מבטיח נשבר, ולכן הן לא בדקו את מה שהשם שלהן אומר. הרביעית (:336) בדקה סדר ברשימת `hidden` — אבל הרשימה בנויה לפי סדר התצוגה ולא לפי סדר ההסרה, כך שהיא תמיד עברה. כל אחת קיבלה קלט שמפעיל את מה שהשם שלה מבטיח, והנחות מדויקות על `visible`/`hidden`.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | b9fea3350 | :336 "plugin hides before search" | `partitionToolbarActionsForWidth` + `toolbarOverflowOrder` (responsive_action_bar.dart). משתמש יחיד: `ResponsiveActionBar` (responsive_action_bar.dart:453), שמשמש את סרגלי הכלים של הקורא, ה-PDF, הספרייה ועוד | ב-`maxWidth: 40` שתי הפעולות יורדות, ו-`indexOf('plugin') < indexOf('search')` משקף את סדר התצוגה — נכון בכל מקרה | :58 "plugin action moves to overflow before built-ins" | חוזקה: רוחב 120 — רק plugin יורד (`hidden == ['plugin']`). מוטציה: החלפת plugin/search ב-`toolbarOverflowOrder` — הישנה עוברת, החדשה נכשלת |
| 2 | b9fea3350 | :367 "search hides before zoom group" | כנ"ל | קלט זהה ל-:251; בסוף search חוזר והזום נשאר מוסתר — אותה תוצאה גם כשהזום יורד לפני search | :222 "search hides before zoom at width 160 with overflow required" | חוזקה: כפתורי זום רחבים (60) — search (40) יורד לבדו ומספיק, כלומר ה-rank קובע ולא כמות המקום שמתפנה. מוטציה: search אחרי zoomIn ב-`toolbarOverflowOrder` — הישנה עוברת, החדשה נכשלת |
| 3 | b9fea3350 | :412 "zoomOut+zoomIn restore together before search in LIFO order" | לולאת ה-restore (LIFO) ב-`partitionToolbarActionsForWidth` | קלט זהה ל-:251; בצעד הסרת הזום נבדקת רק search, כך שסדר הבדיקה (LIFO מול FIFO) אינו משפיע. ההערות בבדיקה עצמה סותרות את שמה | :469, :507 (LIFO בין plugin ל-search) | חוזקה: קבוצה שלישית (fitMode, 100) יורדת אחרי הזום; LIFO מחזיר את הזום ו-search נשאר מוסתר. מוטציה: לולאת ה-restore מ-0 למעלה (FIFO) — הישנה עוברת, החדשה נכשלת |
| 4 | b9fea3350 | :545 "atomic group returns together or not at all in restore" | בדיקת "כל חברי הקבוצה נכנסים יחד" ב-restore | קלט זהה ל-:251; הזום אף פעם לא נבדק ב-restore בקלט הזה | :281 "zoomOut and zoomIn never split" — בודק פיצול בהסרה, לא ב-restore (המוטציה לא נתפסה בו) | חוזקה: zoomOut, zoomIn, fitMode(60), viewMode ב-120 — יש מקום לכפתור זום אחד בלבד, ואף אחד אינו חוזר. מוטציה: `.take(1)` על `stillHidden` (החזרה חלקית של קבוצה) — הישנה וכל 16 האחרות עוברות, החדשה נכשלת |

## בדיקות
- כל 5 קובצי הבדיקה ב-`test/widgets/navigation/` (בלי תת-התיקיות), `tool/flutter_test_in_ram.sh --coverage`: בסיס upstream/dev c9c41a09b — 30 עברו, 0 נכשלו; ענף — 30 עברו, 0 נכשלו.
- כיסוי (`coverage/lcov.info`): אף שורת lib שכוסתה בבסיס לא אבדה.
- `dart analyze` ו-`dart format --output=none --set-exit-if-changed` על הקובץ: נקי. שינוי רק תחת `test/`.
<!-- SUITE -->
