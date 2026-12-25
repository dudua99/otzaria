READY
QA קבוצה עצמאית (T2, 25.12) של prbody/ta2b-g-fix — ענף test/audit-ta2b, ראש fcd738fec (קומיט אחד על upstream/dev 426c57099). לא נוספו קומיטים; BODY.md זהה לשל היצרן.
כותרת הקטע: בדיקות תוספים: איחוד בדיקת סדר ההרשאות במסך ההתקנה
שורה 1 (איחוד): הבדיקה שהוסרה (:502) נקראה מול #8178 (:531). אין ב-lib כלל "כבויות קודם" — orderedPluginPermissions ממיין לפי סדר ה-enum PluginPermissionGroup בלבד (uiComponents, background, networkAndComputer, personalData, …, general). כל 4 השוואות המיקום של הישנה נמצאות בבדיקה המאוחדת; "פעולה ברקע" נוספה לרשימת הכותרות הממוינת.
  ההצהרה שהוחלפה ('פעולה ברקע' findsNothing → 'אינטרנט, קבצים ומחשב' findsNothing): הכותרת קיימת ב-lib (plugin_permission_groups.dart:21) ואין בקלט הרשאה מהנושא — ההצהרה אינה ריקה.
  מוטציה חוזרת: background אחרי general ב-enum — על dev: :502 נכשלת ו-:531 המקורית עוברת; על הענף: המאוחדת נכשלת. תואם לטענה.
"מי משתמש": orderedPluginPermissions — plugin_install_decision.dart:79 ו-plugin_settings_screen.dart:317 — נכון.
ספירות: test/plugins/view + models בסיס 426c57099 920/0/4 → ענף 919/0/4 — שוחזר. כיסוי: אף שורה לא אבדה (ענף 14108; בבסיס 14101 בהרצה שלי — 7 שורות תלויות תזמון נוספו בענף).
analyze/format נקיים; רק test/; תגיות issue (#2460 #8178) נשמרו; merge-tree מול upstream/dev 4c34c3dd1 נקי; #8180 שנגע בקובץ מוזג — אף PR פתוח (45) לא נוגע בו.
