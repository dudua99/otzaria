READY
ענף: test/audit-utils-file-ta5-15, ראש 1f3db9a0d (מבוסס על upstream/dev 7ebeda0f2).
כותרת PR: בדיקות utils/file: חיזוק בדיקה חלשה ב-zip_limits_test.dart
בדיקה אחת חוזקה, אין הסרות. הבדיקה עברה בגלל XML לא תקין ולא בגלל מגבלת הפריסה.
מוטציה: הסרת assertSafeArchive ב-odt_to_otzaria.dart:59 — הישנה עוברת, החדשה נכשלת; אף בדיקה אחרת בתיקייה לא תופסת.
test/utils/file: בסיס 1420/43/0, ענף 1420/43/0. כיסוי זהה (9505). analyze/format נקיים. רק test/; הקובץ אינו ברשימת ה-PRs הפתוחים.
הערה למתאם: גם לקריאות assertSafeArchive בממירי DOCX/EPUB/Word XML אין בדיקה דרך הממיר (נבדק: הסרת שלוש הקריאות לא מכשילה אף בדיקה ב-test/utils/file) — זה פער כיסוי, לא נכלל כאן.
הבדיקה העצמאית (QA) עדיין לא נעשתה.
