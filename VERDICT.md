READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-widgets-lists-ta3-5 @ 8a77eb999 (קומיט אחד על upstream/dev c9c41a09b; רק test/widgets/lists/items_list_view_test.dart, +6).
כותרת: בדיקות widgets/lists: בדיקת המיון בודקת את סדר הפריטים
חיזוק אחד, 0 הסרות. מוטציה שוחזרה: מחיקת `entries.sort(...)` (items_list_view.dart:162) — הקובץ הישן (מ-c9c41a09b) עובר כולו, וכך גם כל ארבעת הקבצים האחרים שמייבאים את items_list_view.dart (bookmarks, history ×2, a11y_cross_cutting); בחדש נכשלת רק "ממיין פריטים לפי הקריטריון לפני הצגה".
"מי משתמש" אומת: ItemsListView ב-bookmark_screen.dart:470 וב-history_screen.dart:222.
בדיקות (Flutter 3.50.1, 15 הקבצים ב-test/widgets/lists/, --coverage): בסיס 159/0 נכשלו; ענף 159/0. כיסוי: 0 שורות lib אבדו.
dart analyze + dart format נקיים; הקובץ לא ברשימת ה-PRs הפתוחים; אין תגי issue שהוסרו.
merge-tree מול upstream/dev הנוכחי נקי; 97 PRs פתוחים — אף אחד לא נוגע בקובץ.
