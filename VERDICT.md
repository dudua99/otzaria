READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים לענף.
ענף: test/audit-plugins-view-ta2-15 @ 34dc8c3cb (2 קומיטים על upstream/dev c9c41a09b: חיזוק + פורמט נפרד; רק test/plugins/view/plugin_background_host_test.dart).
כותרת: בדיקות plugins/view: בדיקת שער run_on_startup ב-host מחווטת לשירות ההערה
חיזוק אחד, 0 הסרות. מוטציה שוחזרה: plugin_startup_contributions_service.dart:295 `if (!granted.contains(pluginRunOnStartupPermission))` → `if (false)` — כל 32 הבדיקות בקובץ הישן (מ-c9c41a09b) עוברות; בחדש נכשלת רק הבדיקה שחוזקה (Expected 0, Actual 1). בלי מוטציה הקובץ החדש 32/32.
קומיט הפורמט אומת: הקובץ בבסיס נכשל ב-dart format, והקומיט שווה בדיוק ל-dart format על הקומיט הקודם.
"מי משתמש" אומת: PluginBackgroundHost ב-main_window_screen.dart:4206.
בדיקות (Flutter 3.50.1, test/plugins/view כולה — 47 קבצים כולל widgets/, --coverage): בסיס 645/4 דולגו/0 נכשלו; ענף 645/4/0. (גוף ה-PR אמר 45 קבצים/630 — תוקן ב-BODY.md למספרים שנמדדו כאן.)
כיסוי: אבדו רק developer_diagnostics.dart:212,566-572 (רישום slow_frame — תלוי עומס, הריצות רצו במקביל); לא קשור לשינוי. ב-BODY.md נוסח בהתאם.
dart analyze + dart format נקיים; אין תגי issue שהוסרו.
להחלטת המתאם: PR #7522 הפתוח (issue #7339) משנה את אותו קובץ (+16/-8), והקובץ חסר ב-notes/testaudit-openprs.txt (הרשימה לא עדכנית). git merge-tree של הענף מול #7522 — נקי, אין קונפליקט; merge-tree מול upstream/dev הנוכחי נקי. שאר 96 ה-PRs הפתוחים לא נוגעים בקובץ.
