READY
QA בלתי-תלוי ל-prbody/ta7-2-fix. ענף test/audit-pdf-book-ta7-2, ראש 2ef718f19 (ללא קומיטים חדשים).
כותרת PR: בדיקות pdf_book: הסרת כפילות במסע הקריאה וחיזוק בדיקת searchMode
1. הסרות: כל שלב במסע הקריאה מכוסה ב-pdf_book_bloc_test.dart (טעינה/שגיאה 'הספר איננו קיים' :177, UpdateSearchText :775, alternativeWords :800, חלוניות :667-750, זום :385/:417, SetLayoutMode :464-491, SetLoadingState :904-920, close :1346). "אירועים על Initial" — :395 ו-:709 עם expect []. spacingValues — :822 (מפתח אחד במקום שניים; אותו נתיב קוד).
2. מוטציות (5) בקוד ה-bloc מול 2 הקבצים: sidebarWidth / loadSucceeded / spacingValues / searchMode — נכשלות בבדיקות שנשארו. הסרת "if layoutMode == ... return" שורדת — אבל שורדת גם בבסיס עם המסע המקורי (Bloc לא פולט מצב שווה), כלומר אין אובדן.
3. FIX-WEAK אומת: תחת המוטציה ב-:710 הבדיקה הישנה עוברת, החדשה נכשלת.
4. שינוי ב-test/ בלבד (קובץ אחד); לא ב-testaudit-openprs.txt; analyze/format נקיים; merge-tree מול upstream/dev 46dd7454f נקי.
בדיקות test/pdf_book: ענף 1276 עברו 0 נכשלו; upstream/dev העדכני 1280 (= 1279 של היצרן + בדיקה חדשה pdf_hand_mode_grabbing_cursor_test שנוספה ל-dev בינתיים). ההפרש 3 + 1 מוסבר.
כיסוי pdf_book_bloc.dart בענף: LH 385 — תואם לנטען.
החלטה פתוחה (מהיצרן): בדיקות TabsBloc בקובץ (ניווט טאבים) — נשארו; לא נגעתי.
בדיקה ויזואלית: לא נדרשת.
