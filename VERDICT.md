READY
ענף חדש: feat/book-bookmark-last-position-7985-r23 @ fb881c79e (ענף ה-PR feat/book-bookmark-last-position-7985 לא נגעתי בו).
בסיס: upstream/dev 5d9aabf7e. ארבעה commits: f12b78f6e, a0e4f5b79, 3c205aafe (הבדיקות שאושרו, 8022t) אחרי rebase, ועוד commit בדיקה אחד חדש.
התנגשות אחת ב-rebase: lib/bookmarks/view/bookmark_screen.dart, `_openBook`. #8076 הוסיף שם את `onOpenPosition`. בפתרון הבדיקה של `followsLastPosition` באה לפניו. בלי זה סימניית ספר ב-PDF (אינדקס 1) קופצת לעמוד 1.
range-diff: commits 1 ו-3 זהים (=). ב-commit 2 השינוי היחיד הוא סדר שני התנאים והערה של שתי שורות. זהות ה-PDF לפי מסמך (#8076, bookIdentity) נשארה כמו שהיא, וה-followsLastPosition ב-bookmarkIdentity נשמר.
בדיקה חדשה: test/pdf_book/pdf_bookmarks_navigation_test.dart "סימניית ספר בלשונית הסימניות של PDF פתוח נשארת בעמוד הנוכחי". PdfBookScreen אמיתי, לשונית הסימניות, עמוד 3 ואז סימניית הספר: העמוד נשאר 3 באותה כרטיסייה. כשהסדר הפוך היא נכשלת (Expected 3, Actual 1). נוסף לבדיקה HistoryBloc מדומה, כי המתאם קורא אותו.
בדיקות השומר (book_bookmark_menu_guard_test) עוברות כמו שהן. הלשונית החדשה לא דרשה לשנות את רשימת הקבצים המותרים, כי היא משתמשת ב-BookmarkView הקיים.
flutter test -j 1 על 19 קבצים: בענף 516 עברו, 1 דולגה, 0 נכשלו. על dev (17 קבצים) 495 עברו, 1 דולגה, 0 נכשלו.
flutter analyze על כל הפרויקט: אין בעיות. dart format: נקי. ui_lint: אין הפרות חדשות. pubspec.lock לא השתנה.
התנגשויות: merge-tree מול 25 ה-PR-ים הפתוחים, אין התנגשות חדשה.
אין שינוי חזותי, ולכן אין צילומים. זה שינוי התנהגות בלבד: הספר נשאר בעמוד ולא קופץ.
כדי לעדכן את PR #8022 צריך להעביר את ענף ה-PR ל-fb881c79e (force push של המתאם), או לפתוח אותו מחדש מהענף הזה. BODY.md המעודכן מוכן. בו נוסף משפט על #8076, וסעיף "להחלטת המתחזקים" הוחלף בהחלטה של Nathaniel.
REPLY.md: תגובה ל-Y-PLONI.
