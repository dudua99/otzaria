NOT READY
NEEDS REPORT: בדוח של #8542 (diagnostics.json): הרשאות שניתנו לתוסף io.github.yehudazakesh.chavruta 10.0.0 — האם workspace.manage ו/או reader.open; ואם יש בדוח יומן קריאות גשר, קריאות workspace.switch / workspace.create עם switchTo / plugin.openSelf / reader.activateTab מהתוסף. בנוסף: חבילת התוסף 10.0.0 (index.html/js) — אם היא קוראת לאחת מהן מתוך מאזין לאירוע (פתיחת ספר, plugin.page_opened, נראות) ולא מלחיצה.
מה נמצא בקוד (dev 1276864e5): אין באפליקציה מסלול שבוחר כרטיסיית תוסף או מחליף שולחן עבודה בלי פעולת משתמש — חוץ מבקשה של תוסף דרך הגשר. ארבע קריאות גשר עושות זאת, ואף אחת לא דורשת מחווה של משתמש (_requireUserActivation קיים ומשמש רק לדיאלוגים ומסך מלא):
- workspace.switch, workspace.create({switchTo:true}) (הרשאת workspace.manage, plugin_bridge_adapter.dart _handleWorkspace/_switchWorkspace) — מחליף את שולחן העבודה של החלון. נכנס ב-1b1ea3fa5 (31.8, 0.9.97). הבדיקות הקיימות ב-test/plugins/bridge/plugin_bridge_workspace_api_test.dart ("מעבר שומר את הכרטיסיות..." ועוד) מראות שהמעבר קורה בלי שום בדיקת מחווה.
- plugin.openSelf (PluginPageLauncher.open) — מביא את כרטיסיית התוסף לחזית.
- reader.activateTab (הרשאת reader.open) — SetCurrentTab לכל כרטיסייה.
תוסף בשם "חברותא" שיוצר/מחליף לשולחן "חברותא" (create עם reuseExisting+switchTo) מתוך מאזין לאירועים יסביר בדיוק "כמעט כל פעם שאני פותח משהו אני מועבר לשולחן חברותא". את זה לא הוכחתי: קוד התוסף לא נגיש מכאן (github.com חסום, אין עותק במאגר). לכן אין תיקון ספקולטיבי.
אפשרויות למתחזקים אחרי האימות: (א) לדרוש מחווה של משתמש (navigator.userActivation, כמו בדיאלוגים) ב-workspace.switch / create+switchTo / plugin.openSelf / reader.activateTab — שינוי חוזה לכל התוספים; (ב) לדחות אותן כשכרטיסיית התוסף אינה הכרטיסייה הפעילה בחלון; (ג) תיקון בצד התוסף בלבד (פנייה למפתח התוסף). אין הגדרה חדשה בשום אפשרות.
חלק 2 (מסך ריק בהודעה): משפחת #7427 / #4476 / PR #6882 (מצב HWND של WebView2), לא נבדק כאן.
אין ענף ואין קוד. claim/fix-ws8542.
