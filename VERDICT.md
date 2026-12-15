READY
בקרה בלתי תלויה (QA) של תוצאת ביקורת הבדיקות test/plugins/plugin_method_versions_test.dart.
ענף: test/audit-plugins-root-ta2-14 — ראש b6075382d (ללא קומיטים חדשים מה-QA).
כותרת PR: בדיקות plugins: הסרת בדיקות כפולות בהתאמת גרסאות API
- שתי ההסרות (לכל method מוכר יש גרסה; כל method במפה מוכר): שתי הקבוצות נגזרות מ-pluginApiMethods (plugin_api_catalog.dart:747/762), והחוזה נבדק חזק יותר ב-plugin_api_catalog_test.dart:13/:82/:87 וב-plugin_spec_freshness_test.dart:297.
- 3 מוטציות (גרסה חסרה למתועדת; גרסה ל-requestInstall הלא מתועדת; שיטה לא מתועדת חדשה עם גרסה): הקובץ הישן נכשל בבדיקה שהוסרה, ובכל אחת לפחות 4 בדיקות שנשארו נכשלות. אושר.
- "מי משתמש": getters @visibleForTesting, בשימוש בבדיקות נוספות — לא קוד מת. נכון.
- שורש test/plugins (7 קבצים): בסיס (dev 1b20b6096) 32 עברו; ענף 30 עברו; 0 כשלים.
- analyze/format נקיים; רק test/; אין תגי issue שהוסרו; לא ברשימת קבצי PR פתוחים; merge-tree נקי; אף PR פתוח לא נוגע בקובץ.
- BODY.md של התיקון הורחב בפרטי הבדיקות והמוטציות.
