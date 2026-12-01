# #2962 בעיה אחרי הפעלה מחדש
filed: 2026-10-21 by OtzariaBot | labels: from-forum | assigned: - | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

אני לא יודע אם זה באג בתוכנה

אם עושים הפעלה מחדש למחשב אז אי אפשר לפתוח קבצים מהמחשב בתוספים כגון 2 תוספי הPDF (וכן הם לא מזהים את הגשר, ספציפית בתוסף PDF אבל אני לא חושב שזה קשור אליו)
הוא פשוט לא מזהה את הקבצים במחשב ואי אפשר לפתוח כלום

רק אחרי כמה דקות ארוכות (לא ספרתי, אבל זמן ממושך) הוא מצליח לפתוח וכן להתחבר לגשר

---
https://otzaria.org/forum/post/44880

<!-- forum-labels: from-forum -->

## Comments
**Y-PLONI** 2026-11-03T14:24:
**אבחון:** ב־`5fecad2` נבדק המסלול WebView→גשר→בחירת קובץ. נמצא עיכוב אפשרי משותף: `onWebViewCreated` קורא ל־[`markLoadAttemptSync`](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/plugins/view/plugin_tab_page.dart#L692-L702) לפני חיבור הגשר, והקריאה [כותבת לדיסק עם `flush: true`](https://github.com/Otzaria/otzaria/blob/5fecad2df9869a03319346d4ff2134256a0e40d9/lib/plugins/services/plugin_crash_guard.dart#L200-L213). דיסק איטי עלול לעכב את הגשר, אך אין ראיה שזה הגורם לדקות ההמתנה המדווחות.

**דרך פעולה:** למדוד לאחר אתחול את זמני יצירת WebView, סיום הכתיבה, `plugin.ready` ופתיחת הבורר. #4014 פתוח ומסיר את החסימה הסינכרונית; הוא עדיין ממתין לשמירה לפני יצירת WebView, ולכן אינו תיקון מאומת לדיווח.

**אימות:** לא בוצע שחזור. נדרשים מערכת הפעלה, גרסאות אוצריא ושמות/גרסאות שני התוספים, לוג מההפעלה הבעייתית, והבחנה האם הבורר לא נפתח, מציג תיקייה ריקה או שהפתיחה נכשלת אחרי בחירה. להשוות מול פתיחה חוזרת של אותו PDF מקומי.

<!-- otzaria-issue-audit:2026-11-03:2962 -->

**yom-chadash** 2026-11-28T22:17:
### עדכון: הכתיבה החוסמת תוקנה; ההמתנה הארוכה לאחר אתחול עדיין אינה מיוחסת לגורם מוכח

נבדקו [הפוסט המקורי](https://otzaria.org/forum/post/44880), השרשור והקוד ב־`dev@5c075bf`. הפוסט הציבורי אינו מוסיף שמות או גרסאות של שני תוספי ה־PDF, או תיעוד שמזהה באיזה שלב פתיחת הקובץ נעצרת. אין בסיס לבחור תוסף מסוים מהחנות כתחליף לזה שדווח.

יש שינוי מהותי מאז האבחון הקודם: [PR #4014](https://github.com/Otzaria/otzaria/pull/4014) **מוזג ב־3.11**. [`PluginCrashGuard` כותב כעת בתור אסינכרוני סדרתי](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/services/plugin_crash_guard.dart#L190-L208), ולכן אין עוד במסלול שנבדק כתיבת `flush` סינכרונית על תהליכון הממשק. עם זאת, [יצירת ה־WebView ממתינה לסיום שמירת הסימון](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_tab_page.dart#L516-L547); זה משמר את ההגנה מפני קריסת תוסף. ה־PR אינו הוכחה שזוהתה או בוטלה המתנה של דקות אצל המדווח.

התחנות הנוכחיות שנבדקו נפרדות:

1. שמירת הסימון מסתיימת ורק אז [נוצר ה־WebView ונדרך שעון אבחון היצירה](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_tab_page.dart#L734-L757). שעון זה אינו מודד את ההמתנה הקודמת לשמירת הסימון.
2. `onWebViewCreated` מחבר את המארח; [`attachPluginController`](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_webview_host.dart#L607-L625) רושם controller ו־[מטפלי RPC של הגשר](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/bridge/plugin_bridge_handler.dart#L67-L90). קיום controller ורישום הגשר אינם זהים לסיום אתחול ה־SDK בדף.
3. במסלול טעינת הדף מחכים, בין היתר, לנתוני גופנים והרשאות, ואז [מפעילים את boot](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_tab_page.dart#L875-L929). [עד ה־boot, קריאת SDK מוחזרת כ־not ready; אחריו משוגר plugin.ready](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/view/plugin_sdk_scripts.dart#L16-L44). לכן צריך למדוד גם את התחנה הזו, ולא רק יצירת חלון נייטיבי.
4. אם התוסף משתמש ב־`fs.pickUserFile`, [בחירת הקובץ, בדיקת קיומו ורישום URL מורשה הם שלב מאוחר יותר](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/lib/plugins/bridge/plugin_bridge_adapter.dart#L6133-L6179). תוסף שמשתמש בבורר HTML עובר מסלול אחר. ללא זיהוי התוסף לא ניתן להחליף בין המסלולים או להסיק ש״הגשר לא זוהה״ הוא בהכרח כשל בדיסק.

**המשך טיפול:** להשוות פתיחה ראשונה אחרי אתחול מחשב לפתיחה חוזרת של אותו תוסף ואותו PDF מקומי, בבנייה מזוהה. לרשום משך שמירת הסימון, יצירת ה־WebView, רישום הגשר, `plugin.ready`, בקשת הבורר וחזרת הקובץ. החסר המינימלי הוא שם/גרסת התוסף, מערכת הפעלה ובניית אוצריא, ואיזה מצב נראה: הבורר אינו נפתח, נפתח אך אינו מציג קובץ, או שהקובץ נבחר ואינו נטען. אין צורך במסד ספרייה. אם השמירה היא התחנה האיטית, יש לטפל בה בלי לבטל את חוזה השמירה לפני יצירה נייטיבית; אם ה־SDK מוכן והעיכוב רק בבורר או בטעינה, יש לתקן את התחנה שנמדדה.

**אימות:** נקראו בדיקות ה־crash guard, כולל [הבקרה שאין כתיבת IO סינכרונית](https://github.com/Otzaria/otzaria/blob/5c075bf95113ea0a7d6b685e1c41ecdbdb59ff20/test/plugins/services/plugin_crash_guard_test.dart#L218-L233) והבעלות על ניסיון טעינה. יש לשמר בבדיקת התיקון סגירה בזמן שמירה, ניסיון חוזר ותוסף מוכן לצד תוסף שממשיך להיטען. לא הורצו כאן Windows, אתחול מחשב או שני התוספים המדווחים; לא נקבעה סיבה היסטורית ולא הוכרז פתרון מלא.

<!-- otzaria-issue-audit:2026-11-28:2962 -->

