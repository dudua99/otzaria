## מה נבדק
תיקיית `test/text_book/` (קבצי השורש בלבד, 11 קבצים; 3 מהם ברשימת PR פתוחים ודולגו: available_commentators_user_book, commentators_closed_library, per_book_reading_metrics). נסקרו 8 קבצים, כ-60 בדיקות. פסק דין: KEEP ברובן; חיזוק בדיקה חלשה: 5; הסרות: 0.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1-5 | f8267dec3 | test/text_book/commentary_grouping_test.dart: Groups consecutive links from same book; Separates non-consecutive links…; Groups only consecutive segments…; Handles empty list; Handles single link | CommentaryService.groupConsecutiveLinks — נקרא דרך groupConsecutiveLinksAsync מ-commentary_list_base.dart (מקור ייצור אחד) | הבדיקות קראו ל-`groupConsecutiveLinksForTesting`, עותק של הלוגיקה שהודבק בקובץ הבדיקה עצמו — נושא שגוי: שבירת הקוד האמיתי לא הייתה מפילה אותן | רק בדיקת ה-Async באותו קובץ (קוד אמיתי, שלושה קישורים) | FIX-WEAK: הוחלפו לקריאה ל-CommentaryService.groupConsecutiveLinks, העותק נמחק. מוטציה: `currentTitle == null || currentTitle != title` → `currentTitle == null` ב-commentary_service.dart: הבדיקה הישנה עוברת, 4 מהחדשות נכשלות |

## בדיקות
- ריצת 11 קבצי שורש text_book: ענף 96 עוברות / 0 נכשלות; בסיס (upstream/dev) 96 / 0. אין הסרת בדיקות, המספרים זהים.
- כיסוי: לא הוסרה אף בדיקה; הקוד האמיתי של groupConsecutiveLinks מכוסה כעת ישירות (לפני כן רק דרך בדיקת ה-Async). לא הורץ lcov מלא.
- dart analyze ו-dart format נקיים על הקובץ. הדיף נוגע בקובץ אחד תחת test/.
<!-- SUITE -->
