READY
ענף: test/audit-plugins-services-ta12-3, ראש: c8f1ba6a6 (9 קומיטים מעל upstream/dev 04dd3bb51: 8 תוכן + קומיט פורמט אחד ל-plugin_text_reader_registry_test.dart — הפורמטר מוסיף שורות ריקות בין קבוצות import שלא נגענו בהן; נשמר בנפרד כנדרש).
כותרת PR: בדיקות plugins/services: חיזוק בדיקות חלשות והסרת כפילויות (חלק ב)
15 בדיקות ב-8 קבצים: 2 הוסרו ככפילות (text_normalization, plugin_ignore), 13 חוזקו (path_safety_folder ×7 — הודעת הדחייה במקום isNotNull; report_service ×2; manifest_validator; text_reader_registry; reader_section_content_tracker — hash מדויק; webview2_creation_diagnostics — בדיקה לא יציבה שנכשלה בריצת כיסוי איטית).
מוטציה לכל שורה בטבלה ב-BODY.md (הישנה עוברת/החדשה נכשלת; בהסרות — הבדיקות הנותרות נכשלות; לבדיקה הלא-יציבה — השהיה מלאכותית בקוד).
תיקיית test/plugins/services: בסיס 2264 עברו / 12 דולגו / 0 נכשלו; ענף 2262 / 12 / 0. הפרש 2 = הבדיקות שהוסרו.
כיסוי: 0 שורות שאבדו (בסיס 21,976 מכוסות; ענף 22,190).
analyze + dart format נקיים על כל הקבצים שנגענו (בראש הענף).
לא נגענו בקבצי lib/, ב-plugin_network_optional_test.dart (PR פתוח) ולא בקבצים שברישום של claim/ta2.
החלטות להכרעה: אין. קוד מת: אין.
הערה: ענף test/audit-plugins-services-ta12-1 על המקור הוא עותק זהה של ta12-2 (נדחף בטעות לפני שינוי שם) — אפשר למחוק.
