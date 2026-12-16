READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-core-ta11-12 @ 1f232e79c (קומיט אחד על upstream/dev c9c41a09b; רק test/core/connectivity_status_service_test.dart).
כותרת: בדיקות core: איחוד שתי בדיקות קאש של מצב החיבור
איחוד 2→1: הבדיקה המאוחדת מכילה את שתי ההנחות (25 קריאות אחרי נפילת הרשת עדיין "מחובר" + בדיקת רשת אחת) — חזקה משתיהן; שום הנחה לא אבדה.
מוטציה שוחזרה: connectivity_status_service.dart:111 → `return null;` (ביטול הקאש) — בקובץ הישן שתי הבדיקות נכשלות; בחדש המאוחדת נכשלת, ועוד 6 בדיקות קאש/bootPayload בשני הקבצים.
"מי משתמש" אומת: plugin_bridge_adapter.dart:1580, plugin_webview_host.dart:935, about_settings_tab.dart:853.
בדיקות (Flutter 3.50.1, 61 הקבצים ב-test/core/ בלי תת-תיקיות, --coverage): בסיס c9c41a09b 698/5 דולגו/2 נכשלו; ענף 697/5/2 — ההפרש = הבדיקה שאוחדה. 2 הכישלונות זהים בבסיס ובענף: app_paths_test "תיקיית מסדים מוגנת מכתיבה" ×2 (ריצה כ-root עוקפת הרשאות כתיבה) — לא קשור.
כיסוי: 0 שורות lib אבדו. dart analyze + dart format נקיים; הקובץ לא ברשימת ה-PRs הפתוחים; אין תגי issue שהוסרו.
merge-tree מול upstream/dev הנוכחי נקי; 97 PRs פתוחים — אף אחד לא נוגע בקובץ.
