READY
QA עצמאי של ta2-10 (notes/testaudit.md סעיף 4). לא נדרשו קומיטים חדשים.
ענף: test/audit-plugins-bridge-ta2-10 — ראש eb50cf2a5 (ללא שינוי).
כותרת PR: בדיקות plugins/bridge: איחוד בדיקה כפולה וחיזוק בדיקות חלשות
FIX-WEAK 1 (url לא תקין, 539f45513): מוטציה "invalid URL" → error.forbidden — בסיס עובר 35/0, ענף נכשל ‎+34 -1.
FIX-WEAK 2 (tapEvent, 6b1dce36f): מוטציה הודעה → 'x' — בסיס 6/0, ענף ‎+5 -1. dispatchedTopics קיים בקובץ.
3 (bf3ddcf0d): ההצהרה networkEnabled בדקה רק את הערך המילולי `networkEnabled: false` שה-fixture בנה (שורה 139) — הסרה נכונה (NOOP).
איחוד 4 (ui.print בלי עימוד, eb50cf2a5): מוטציה _parsePdfLayout מחזיר layout תמיד — 2 נכשלות בבסיס ו-2 בענף (כולל הבדיקה המאוחדת). זיהוי נשמר; קיימת גם בדיקה שלישית "בלי ארגומנטי עימוד לא נבנה layout".
קומיטי הפורמט נחוצים: על dev שני הקבצים נכשלים ב-dart format (אומת) — נשארים.
"מי משתמש היום": אומת (plugin_bridge_adapter.dart: _requireAllowedNetworkUri:9645, tapEvent:5793, _parsePdfLayout:6231).
בדיקות test/plugins/bridge: בסיס הענף 1100 עברו/1 דולגה/1 נכשלה, ענף 1099/1/1 (הכישלון קיים בשני הצדדים, root). dev העדכני 1101 — בדיקה חדשה בקובץ שהענף לא נוגע בו.
רק test/ השתנה; הקבצים אינם ב-testaudit-openprs.txt; אין תגיות issue שהוסרו. analyze/format נקיים.
קונפליקטים: merge-tree מול upstream/dev (1b20b6096) נקי. PR #7336 (פתוח) נוגע ב-plugin_bridge_ui_message_tap_test.dart — merge-tree מול הענף נקי, אין קונפליקט חדש.
ממצא נוסף של המפיק (url שאינו מחרוזת → TypeError ב-lib) נשאר כהערה, לא שונה.
בדיקה ויזואלית: לא רלוונטית.
