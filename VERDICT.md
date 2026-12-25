READY
ענף: test/audit-ta12b — ראש 4bea3d3eb, 3 קומיטים על upstream/dev 52cd389b0 (קובץ אחד וסוג אחד בכל קומיט).
כותרת הקטע: בדיקות שירותי תוספים: חיזוק בדיקות חלשות ואיחוד בדיקה כפולה בהתקנה
למה ענף חדש: test/audit-ta12 מוזג (#7809) — אין לדחוף אליו.
מה נבדק: כ-55 בדיקות שנוספו ל-dev אחרי הסקירה הקודמת ב-8 קבצים שכבר היו ביומן (git diff 12f37c22c..dev).
plugins/services — 2 חוזקו (plugin_report_service_test:760 קלט שלא חצה בין התורים; bundled_plugin_seed_service_test isNotNull → ערך מדויק), 1 אוחדה (plugin_installer_service_test «ביטול לפני הסיום» → :276).
מוטציות: _enqueueIfNeeded מחפש רק בתור של הסוג — ישנה עוברת, חדשה נכשלת; installer :332 sha256.substring(1) — ישנה עוברת, חדשה נכשלת; איחוד: prepare שומר אמון → הבדיקה שנשארה נכשלת, cancel בלי הסרת הממתין → אף בדיקה לא נכשלת (גם לא שאוחדה).
אימות: test/plugins/services בסיס 2367/0/12 ← ענף 2366/0/12 (‏-1); כיסוי 0 אבד (+94 בקוד חיפוש תלוי תזמון, לא קשור); analyze/format נקיים; רק test/.
צריך QA קבוצה (qa-ta12b-g) על ידי עובד אחר.
