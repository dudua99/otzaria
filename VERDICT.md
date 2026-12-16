READY
QA עצמאי לענף test/audit-utils-file-ta5-15, ראש 1f3db9a0d (קומיט אחד על upstream/dev 7ebeda0f2). לא נוספו קומיטים.
כותרת PR: בדיקות utils/file: חיזוק בדיקה חלשה ב-zip_limits_test.dart
- המוטציה שוחזרה ב-worktree של 7ebeda0f2: הוסרה השורה assertSafeArchive(archive, format: DocumentFormat.odt) ב-odt_to_otzaria.dart:59. הקובץ הישן עובר (7/7), כל test/utils/file הישנה עוברת (1420/0/43), והקובץ החדש נופל בבדיקה 'ODT עם רשומה מנופחת נדחה לפני קריאת התוכן'. בלי המוטציה הקובץ החדש עובר (7/7).
- הבדיקה המקבילה odt_to_otzaria_test.dart:543 קיימת ובודקת XML פגום. "מי משתמש": assertSafeArchive נקראת מ-docx, epub, odt ו-word_xml. שתי הטענות נכונות.
- test/utils/file: בבסיס 1420/0/43, בענף 1420/0/43 (שוחזר).
- כיסוי של zip_limits_test.dart: 630 שורות lib לפני ואחרי, אותה קבוצה.
- dart analyze ו-format נקיים. רק test/. הקובץ אינו ברשימת ה-PR הפתוחים. merge-tree מול upstream/dev 6693398b7 נקי.
BODY.md: גוף ה-PR של המתקן, בלי שינוי.
