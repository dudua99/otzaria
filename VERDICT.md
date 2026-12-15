READY
QA בלתי תלוי ל-ta2-7 (סעיף 4 ב-testaudit). לא נדרשו קומיטים.
ענף: test/audit-plugins-bridge-ta2-7, ראש b9070e89d (ללא שינוי).
כותרת PR: בדיקות plugins/bridge: חיזוק בדיקות חלשות
7 שורות "חיזוק" אומתו במוטציה אחת-לכל-בדיקה ב-worktree של dev (Both lat and lng / not_found ב-getBookContent / ids must be an array / newTab requires openPlugin / offline ... disabled / bookUid קבוע / app.getInfo → bogus.perm):
 הגרסאות הישנות של 7 הבדיקות עוברות, הגרסאות החדשות של כל 7 נכשלות.
עמודת "מי משתמש היום" נבדקה ב-git grep (adapter:8020/1963/1943, context_menu_registry:249, plugin_report_service:142, plugin_book_identity:111, plugin_api_catalog) — נכון.
שני קומיטי הפורמט: הקבצים ב-dev אינם מפורמטים לפי Dart 3.14 (flutter 3.50.1 של ה-CI); בראש הענף dart format לא משנה דבר.
בדיקות test/plugins/bridge/: dev 1b20b6096 ‏1101/1 דילוג/1 כשל; הענף ממוזג עם dev — זהה. (הענף לבדו על בסיסו 04dd3bb51: ‏1100 — ההפרש הוא בדיקה שנוספה ל-dev בקובץ אחר אחרי נקודת ההסתעפות.) הכשל הקיים — chmod כ-root, נכשל גם ב-dev.
BODY.md עודכן במספרים המדויקים מול dev העדכני ובתוצאת המוטציות.
analyze/format נקיים; רק test/ השתנה; הקבצים אינם ברשימת PRs פתוחים; merge-tree מול dev נקי.
אין החלטות פתוחות; אין צורך בבדיקה חזותית.
