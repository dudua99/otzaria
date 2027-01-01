## פיצול קובץ ארוך: התפריטים המשותפים (split37)

הקובץ `lib/widgets/misc/app_popup_menu.dart` (1545 שורות) פוצל לשלושה קבצים, וכל אחד עוסק בנושא אחד. הקוד רק הועבר ממקום למקום, בלי שום שינוי בהתנהגות.

### מה פוצל
| קובץ | לפני | אחרי | קבצים חדשים |
|---|---|---|---|
| `lib/widgets/misc/app_popup_menu.dart` | 1545 | 829 | `app_menu_items.dart` (234: בוני שורות התפריט ותת-התפריט), `anchored_app_menu.dart` (500: התפריט שנפתח צמוד לכפתור, part) |

- `app_menu_items.dart` הוא קובץ Dart רגיל עם ייבוא משלו. עברו אליו `buildAppMenuRowContent`, ‏`buildAppPopupMenuItem`, ‏`buildAppCustomPopupMenuItem`, ‏`AppMenuRowEntry`, ‏`buildAppSubmenuItemStyle`, ‏`buildAppSubmenuPopupMenuItem` והווידג'ט הפרטי של שורת תת-התפריט. הקובץ הישן מייצא אותם (`export ... show`), ולכן אף קובץ שמייבא אותו לא השתנה.
- `anchored_app_menu.dart` הוא קובץ `part`: `showAnchoredAppMenu` וה-route, הפריסה, גוף התפריט ומעבר המקשים שלו. הוא משתמש ברשימה הפרטית של התפריטים הפתוחים (`_pushAnchoredMenu`), שמשותפת גם לתפריט החיפוש, ולכן הוא לא יכול להיות קובץ נפרד בלי לשנות שמות.
- בקובץ הישן נשארו `AppPopupMenuButton`, הרשימה של התפריטים הפתוחים ו-`dismissAnchoredAppMenus`, ותפריט החיפוש (`showAnchoredAppSearchMenu`). תפריט החיפוש נשאר כי יש לו רשומות ב-`tool/ui_lint/baseline.json`, וקוד כזה לא עובר לקובץ חדש. `baseline.json` לא השתנה.

commit אחד לכל קובץ חדש. כל commit עובר `analyze` בפני עצמו.

### קבצים שלא פוצלו
אלה הקבצים הארוכים ב-lib שאין עליהם PR פתוח ואין עליהם ענף שלנו שלא מוזג:
- `lib/plugins/utils/fluent_icon_resolver.dart`: קובץ שנוצר אוטומטית (`GENERATED — do not edit manually`).
- `lib/plugins/view/plugin_webview_host.dart` (1087): mixin אחד של מארח WebView לתוספים. זה נושא אחד, והעברת מתודות מתוך mixin משנה את אופן הקריאה שלהן.
- `lib/widgets/layout/adaptive_side_pane.dart` (992): ווידג'ט אחד עם ה-State שלו.
- כל קובץ ארוך יותר ב-lib נוגע בו PR פתוח או ענף שלנו שעוד לא מוזג.

## בדיקות
- `split_check.py`: ‏MISSING code 0. ‏ADDED code 6, וכולם שמות ברשימת ה-`export ... show` של הקובץ הישן. שמות ברמה העליונה: 28 לפני ו-28 אחרי.
- מספר ההפניות לכל שם ציבורי שעבר זהה לפני ואחרי (בלי שורות import/export).
- `flutter analyze` על כל הפרויקט: נקי. ‏`dart format`: נקי. ‏ui_lint: אין הפרות חדשות, ו-`baseline.json` לא השתנה.
- CI של ה-fork ‏(Flutter Tests, workflow_dispatch): הענף, ריצה 53066170223, ו-dev ‏ca66bd5a2 באותו זמן, ריצה 53066172750. בשתיהן 18 מתוך 18 המשימות הצליחו (5 רסיסי Linux, ‏Test/Build/Goldens ב-Windows, ‏Analyze, ‏Build (Linux), ‏Responsive ועוד).
- מקומית: 47 קבצי הבדיקה שמשתמשים בתפריטים האלה, עם `flutter test -j 2`. ‏dev: ‏+942 ‏~3. הענף: ‏+942 ‏~3. אין כשלים.
- האפליקציה נבנתה ב-Linux ‏(debug) ועלתה תחת Xvfb בעברית ל-70 שניות בלי FLUTTER ERROR. אין ספרייה במכונה, ולכן התפריטים לא נפתחו מתוך האפליקציה. הבדיקות שמכסות אותם הן 47 הקבצים שלמעלה.
- בדיקה עצמאית (QA): `split_check.py` חזר על אותה תוצאה. בנוסף הושוו הבלוקים שעברו שורה מול שורה מול dev: זהים לגמרי, ההבדל היחיד הוא שורות ריקות בקצוות. ‏`flutter analyze` נקי, ‏`dart format` נקי, ‏`ui_lint --check`: אין הפרות חדשות.
- כל הבדיקות מקומית (Linux, ‏Flutter 3.50.1), הענף מול ‏dev ‏ca66bd5a2: בענף ‏+42350 ‏~452 ‏-27. ב-dev אותם 27 כשלים בדיוק (אותם שמות). כולם נובעים מהרצה כמשתמש root (הרשאות קבצים, ‏SQLITE_READONLY, תיקייה חסומה) ואינם קשורים לתפריטים. על אותם 634 קבצים שהורצו שוב ב-dev אחרי שהזיכרון נגמר: ‏dev ‏+8024 ‏~9, והענף ‏+8024 ‏~9.

<!-- SUITE -->
