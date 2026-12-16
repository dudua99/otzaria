READY
QA בלתי תלוי (סעיף 4). אין קומיטים חדשים — הענף נשאר כפי שהוא.
ענף: test/audit-widgets-ta3-4 @ 57d4915e2 (3 קומיטים על upstream/dev c9c41a09b, קומיט אחד לכל קובץ; 3 קבצים תחת test/widgets, +10/-1).
כותרת: בדיקות widgets: חיזוק בדיקות שלא בדקו את מה שבשמן
6 חיזוקים (1+1+בדיקה אחת ×4 סטטוסים), 0 הסרות. כל המוטציות שוחזרו מול הקבצים הישנים (מ-c9c41a09b) והחדשים באותה ריצה:
- app_top_bar.dart:1009 בלי `- leadingSize.width`: הקובץ הישן עובר כולו; בחדש נכשלת "פריטי סיום ופריטי התחלה מקפלים כל צד בנפרד" (Expected false, Actual true).
- `buildWhen: (previous, current) => previous.items.isNotEmpty` ב-work_status_overlay.dart: כל 22 הישנות עוברות; בחדש נכשלת רק "כשכל המשימות הוסרו ונוספה חדשה...".
- font_dropdown_field.dart:54 `if (result.succeeded)` → `if (true)`: הישנות עוברות; ארבע החדשות נכשלות.
"מי משתמש" אומת: 25 קריאות AppTopBar( ב-lib; FontDropdownField ב-text_settings_tab.dart:724 וב-page_shape_settings_panel.dart:771; WorkStatusOverlay ב-main_window_screen.dart:4197; האיפוס ב-work_status_cubit.dart:154.
בדיקות (Flutter 3.50.1, 80 הקבצים ב-test/widgets/ בלי תת-תיקיות, --coverage): בסיס c9c41a09b 908/0 נכשלו; ענף 908/0. כיסוי: 0 שורות lib אבדו.
dart analyze + dart format נקיים על 3 הקבצים; אף קובץ לא ברשימת ה-PRs הפתוחים; אין תגי issue שהוסרו.
merge-tree מול upstream/dev הנוכחי נקי; 97 PRs פתוחים — אף אחד לא נוגע בקבצים.
