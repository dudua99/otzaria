READY
QA בלתי תלוי לענף test/audit-pdf-book-ta7-21, ראש de160a268 (לא נוספו קומיטים).
כותרת PR: בדיקות pdf_book: הסרת בדיקות כפולות של כללי התפריט ותפריט הקישורים
רשימת ה-PR-ים הפתוחים: הקובץ ברשימה בגלל #7262, שנסגר. בדקתי את כל 68 ה-PR-ים הפתוחים כרגע (ראשים נמשכו, diff מול merge-base): אף אחד לא נוגע ב-test/pdf_book/pdf_book_screen_test.dart.
1. 16 ההסרות נקראו מול הבדיקות המקבילות: 11 הבדיקות הראשונות קראו לעטיפות שהוגדרו בקובץ הבדיקה עצמו, באותם צירופים בדיוק כמו commentators_context_menu_test.dart:790/:817 ו-combined_book_screen_test.dart:1147/:1491. 5 בדיקות הפריט של תפריט הקישורים מכוסות בתיאור המלא ב-pdf_context_menu_pin_test.dart (תוויות, (disabled), מפריד, סדר, ופעולות).
2. מוטציות שחזרתי (worktree נפרד, הקבצים הוחזרו), הבדיקות שנשארו נכשלות:
   - הסרת `!isCommentatorsTabActive` מ-shouldShowOpenCommentatorsPaneEntry → נכשלת commentators_context_menu_test "פתיחת החלונית דורשת…".
   - shouldShowOpenLinksPaneEntry מחזירה `hasLinks` בלבד → נכשלת combined_book_screen_test "מחזירה false כשטאב הקישורים כבר פעיל".
   - `enabled: true` בפריט הקישורים → 2 נכשלות ב-pdf_context_menu_pin_test.
   - כל קישור פותח את הקישור הראשון → נכשלת "כל פריט מפעיל את הפעולה שלו".
3. test/pdf_book עם כיסוי: בסיס 48208cfd8 1275/0/0, ענף 1259/0/0 — ההפרש בדיוק 16. 0 שורות lib שאיבדו כיסוי; commentators_menu.dart 53/53, pdf_context_menu_builders.dart 25/25.
4. dart analyze ו-dart format נקיים. השינוי רק ב-test/ (קובץ אחד, 229-). אין תגיות issue בבדיקות שהוסרו. git merge-tree מול upstream/dev הנוכחי (5af2c4187): נקי.
5. קוד מת: resolveReadyPdfPageNumber — אין קורא ב-lib (אומת ב-git grep).
BODY.md: גוף ה-PR של המתקן, ללא שינוי; אין בו מונחים פנימיים.
