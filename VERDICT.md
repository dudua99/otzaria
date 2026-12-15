READY
QA עצמאי ל-ta11-8 לפי notes/testaudit.md סעיף 4. לא נוספו קומיטים.
ענף: test/audit-core-info-ta11-8 @ dde24ebac (קומיט אחד מעל 04dd3bb51; ממוזג נקי עם upstream/dev 1b20b6096).
כותרת PR: בדיקות core/info: הסרת בדיקת Windows 10 שכפלה את בדיקת ערך הגבול
1. שורת REMOVE (19045): הבדיקה המקבילה (Build 21999, שורה 41 ב-dev) עוברת באותו נתיב קוד (_correctWindowsVersion) עם אותה טענה. מוטציה: הסף ב-os_version.dart הופחת ל-19000, והסוויטה שנשארה נכשלת (21999 [E]). בכל סף בין 19046 ל-21999 רק 21999 תופסת, ולכן היא חזקה יותר.
2. אין שורות FIX-WEAK.
3. "מי משתמש היום" נכון: app_report_collector.dart:283, app_info_service.dart:171, developer_diagnostics.dart:289/818.
4. רק test/ שונה (קובץ אחד). הקובץ לא נמצא ב-testaudit-openprs.txt. לבדיקה שהוסרה לא היה תג issue.
בדיקות (test/core/info, 11 קבצים, ‎-j 1): dev 04dd3bb51: ‏137 עברו, 0 נכשלו. ענף: 136 עברו, 0 נכשלו. כיסוי lcov: 1758 קבצים בשני הצדדים, 0 שורות שאיבדו כיסוי.
analyze ו-format נקיים. merge-tree מול upstream/dev נקי.
אין החלטות פתוחות. בדיקה חזותית לא נדרשת.
