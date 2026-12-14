## מה נבדק
תיקיית `test/text_book/` (קבצי השורש בלבד, 11 קבצים; 3 מהם ברשימת ה-PR הפתוחים ודולגו: available_commentators_user_book, commentators_closed_library, per_book_reading_metrics). נסקרו 8 קבצים, כ-60 בדיקות. רובן נשארו כמו שהן (KEEP). 5 בדיקות חלשות חוזקו, ואף בדיקה לא הוסרה.

| # | קומיט | בדיקה | הקוד הנבדק — מי משתמש בו היום | למה לא בודקת כיום | בדיקה מקבילה | פעולה |
|---|---|---|---|---|---|---|
| 1-5 | f8267dec3 | test/text_book/commentary_grouping_test.dart: Groups consecutive links from same book; Separates non-consecutive links…; Groups only consecutive segments…; Handles empty list; Handles single link | CommentaryService.groupConsecutiveLinks. נקרא דרך groupConsecutiveLinksAsync מ-commentary_list_base.dart:577 ומ-CommentaryService.groupAndSortLinks (commentary_service.dart:451) | הבדיקות קראו ל-`groupConsecutiveLinksForTesting`, עותק של הלוגיקה שהודבק בתוך קובץ הבדיקה. כלומר הן בדקו את העותק ולא את הקוד האמיתי, ושבירה של הקוד האמיתי לא הייתה מפילה אותן | רק בדיקת ה-Async באותו קובץ (קוד אמיתי, שלושה קישורים) | חיזוק בדיקה חלשה (FIX-WEAK): הבדיקות קוראות עכשיו ל-CommentaryService.groupConsecutiveLinks, והעותק נמחק. מוטציה: `currentTitle == null \|\| currentTitle != title` → `currentTitle == null` ב-commentary_service.dart. חמש הבדיקות הישנות עוברות. בגרסה החדשה נכשלות 2 מהן (Separates…, Groups only consecutive…), ואיתן בדיקת ה-Async |

## בדיקות
- 11 קבצי השורש של text_book: בענף 96 עוברות ו-0 נכשלות, וב-base ‏(upstream/dev aa2dcb38d) גם 96 ו-0. לא הוסרה אף בדיקה, ולכן המספרים זהים.
- כיסוי (lcov של commentary_grouping_test.dart): ב-commentary_service.dart מכוסות 96 שורות גם בענף וגם ב-base. לא אבדה אף שורה.
- dart analyze ו-dart format נקיים על הקובץ. ה-diff נוגע רק בקובץ אחד תחת test/, והקובץ לא מופיע ברשימת ה-PR הפתוחים.
<!-- SUITE -->
