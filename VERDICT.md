READY
QA בלתי תלוי לתוצאת 7004rq (ענף refactor/unified-context-menu-7004r @ 025b4c7d6). לא נדרשו תיקונים — לא נדחפו קומיטים.
כותרת PR: ריפקטור: תפריט ההקשר של ספרי טקסט ו-PDF נבנה ממקור אחד. Refs #7004.
נבדק מול ממצאי 7004rq: גופן האייקון בתיאור (1); רשם לכל callback ב-PDF (2); onSearchAllBooks/onSearchInBook ו-commentatorsRefreshStream (2,6); תת־תפריט קישורים ריק ב-PDF מחזיר [פריט חלונית, מפריד] כמו ב-dev (3); reportBook ?? state.book (4); שורת המפרש דרך buildReaderActionsRow — זהה ל-buildSearchAllBooksIconAction שהוסר (5); הבונים המשותפים ב-lib/book_common/utils/reader_context_menu.dart (10); אין שימוש שנשאר בשמות שהוסרו.
בדיקות הקיבוע (24, 4 קבצים) עוברות על dev 78925e2d5 ועל dev העדכני 57a7b0b0f, ועל הענף.
סוויטה (flutter test -j 1, 107 קבצים): ענף 1153/0/0; dev 57a7b0b0f ‏1151/0/0 (ההפרש: בדיקות שנוספו בקבצים ששונו).
analyze + format --set-exit-if-changed נקיים על 15 הקבצים; ui_lint — אין הפרות חדשות.
merge-tree מול dev 57a7b0b0f נקי; מול 45 ה-PRים הפתוחים — אין קונפליקט חדש. גם מול הענפים שעוד לא נפתחו fix/remove-free-report-7003x ו-feat/workspace-name-top-bar-7033 — מיזוג נקי.
הערה קטנה (לא חוסמת): הקובץ ב-book_common מייבא את ReaderMenuSelection מ-text_book/utils — תלות הפוכה קלה; הזזת המחלקה הייתה מגדילה את ה-diff.
נטו שורות ב-lib +29 (כמתועד ב-BODY). צילומים: הצילומים ב-qa-shots/7004r-real תקפים, כי הקיבוע מוכיח שהתפריטים לא השתנו.
