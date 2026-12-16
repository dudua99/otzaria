READY
בדיקה עצמאית (QA) של הענף test/audit-find-ref-repository-ta13-19, ראש a4022a512 (3 קומיטים על 6693398b7, רק test/find_ref/find_ref_repository_test.dart, +14/-21). לא נוספו קומיטים.
כותרת PR: בדיקות find_ref: חיזוק בדיקות שעוברות על קלט ריק והסרת בדיקת outline כפולה
חיזוקים (4), כל מוטציה הורצה על הבדיקה הישנה (מ-dev) ועל החדשה:
- _normalizeForMatch מחזיר את הקלט (find_ref_repository.dart:4649): 'רווחים בלבד…' ו-'קלט המתנרמל לריק…' — ישנות עוברות, חדשות נכשלות.
- _dbHitResults מחזיר ריק כשנשארו טוקנים: 'bookPath מולא מ-getCategoryPath…' ו-'bookPath ריק כשספר לא נמצא…' — ישנות עוברות, חדשות נכשלות.
הסרה (1) 'remainingTokens לא ריק — מחזיר כל הפרקים התואמים': אותה שאילתה ואותו outline כמו 'outline entries מקבלים tocLevel=2' (hasLength(3) + tocLevel).
- מוטציה "רק הפרק הראשון" (if (!matches || results.isNotEmpty) continue): נכשלות 'outline entries מקבלים tocLevel=2' ו-'PDF גמרא: "כריתות ב"…'.
- מוטציה "הפניה בלי שם הספר" (reference: origChapter): נכשלות 3, ביניהן 'remainingTokens לא ריק — מסנן פרקים לא תואמים'.
מי משתמש: findRefs נקרא מ-find_ref_bloc.dart:202 — נכון.
test/find_ref: בסיס 6693398b7 — 1244 עברו / 0 נכשלו / 6 דולגו; ענף — 1243/0/6. ההפרש = הבדיקה שהוסרה.
כיסוי (--coverage test/find_ref): 12743 שורות בבסיס ובענף, אותה קבוצה בדיוק.
dart analyze / dart format נקיים. merge-tree מול upstream/dev הנוכחי (161265224) נקי. הקובץ לא ברשימת ה-PR הפתוחים. אין תג issue בשורות שהוסרו.
הערה: ta13-18 משנה קובץ אחר באותה תיקייה (find_ref_open_result_test) — אין חפיפה.
BODY.md: גוף ה-PR של המחבר בלי שינוי.
