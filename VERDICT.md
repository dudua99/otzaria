READY
ענף: test/audit-plugins-services-ta12-2, ראש: 911162db1 (9 קומיטים מעל upstream/dev 04dd3bb51). קיים גם עותק זהה תחת השם test/audit-plugins-services-ta12-1 (נדחף בטעות לפני שינוי השם) — אפשר למחוק אותו.
כותרת PR: בדיקות plugins/services: הסרת כפילויות וחיזוק בדיקות חלשות
15 בדיקות ב-8 קבצים: 5 הוסרו ככפילות (3 ב-extended_validator, 1 ב-page_launcher_new_instance, 1 ב-reader_selection), 1 הוסרה כלא-בודקת (cookbook_flow — פועלת רק על עותק מקומי של המתכון), 5 חוזקו (extended_validator, file_download_service ×2, deep_link_policy, packager), 4 אוחדו (installer_service — שימוש ב-_writeArchive והסרת isNotNull ריק).
מוטציה לכל שורה בטבלה ב-BODY.md (הבדיקה הישנה עוברת/החדשה נכשלת; בהסרות — הבדיקות הנותרות נכשלות).
תיקייה test/plugins/services: בסיס 2264 עברו / 12 דולגו / 0 נכשלו; ענף 2258 / 12 / 0. הפרש 6 = הבדיקות שהוסרו.
כיסוי: 0 שורות שאבדו (בסיס 21,976 שורות מכוסות; ענף 22,073). בריצת הכיסוי של הענף נכשלה בדיקה אחת לא-יציבה שלא נגענו בה (webview2_creation_diagnostics_test, "logged folder conflict adds a holders entry after it") — תיקון שלה יבוא באצווה הבאה.
analyze + dart format נקיים על כל הקבצים שנגענו; אין קבצי פורמט נפרדים.
לא נגענו בקבצי lib/, ב-plugin_network_optional_test.dart (PR פתוח) ולא בקבצים שברישום של claim/ta2.
שאלה להחלטה: אין. קוד מת: אין (העטיפה stripCommentsForScan היא @visibleForTesting; שני שירותי חיפוש מכילים קוד זהה — ראו BODY).
צילומי מסך: לא רלוונטי (בדיקות בלבד).
