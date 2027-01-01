READY
QA של speed91, ענף perf/lifecycle-0101 @ d8729fed7 (על upstream/dev d568bacbf, dev לא זז). לא נוספו קומיטים.
כותרת PR: ביצועים: מעבר לתוכנה אחרת וחזרה אינו בונה מחדש את מסך ה-PDF. אין issue (שורת מהירות), אין Fixes/Refs.
נכשל על dev: pdf_focus_change_rebuild_test.dart על d568bacbf: 2 נכשלו (Expected 0, Actual 10), 1 עבר; בענף 3/3. pdf_input_gestures_test בענף 27/27.
בדיקות קשורות (test/pdf_book + test/tabs + test/navigation, ‏-j 1): ענף 3,238/1 נכשלה, dev 3,235/1 נכשלה. אותה בדיקה בשניהם (navigation_repository_test "מסד שאינו קריא", כי הסביבה רצה כ-root). ההפרש = 3 הבדיקות החדשות.
analyze ו-format נקיים בשלושת הקבצים, ui_lint יצא ב-0, baseline לא שונה.
קונפליקטים: merge-tree מול כל ראשי ה-PRs ‏>=8000 שלא מוזגו ונוגעים בקבצים (8072 8156 8306 8307 8337 8391 8509 8690 8726 8737 8745): אותה תוצאה מול dev ומול הענף, אין קונפליקט חדש. 8726 8737 8745 אינם נוגעים במחזור החיים.
שורש: setState בכל didChangeAppLifecycleState. build תלוי במצב רק דרך _isPdfVisible, והוא משתנה רק בין inactive ל-hidden, בדיוק onHide/onShow.
בדקתי: אין בקשת פוקוס או post-frame שנשענו על הבנייה מחדש ב-resumed (כל requestFocus מופעל מפעולות משתמש או מטעינה). שחרור התמונות ו-textSearcher.isActive נשארו בכל שינוי מצב.
סדר: addObserver(this) לפני יצירת ה-listener, לכן _appLifecycleState כבר מעודכן כש-onHide/onShow בונים.
assert של AppLifecycleListener: המנוע עובר תמיד דרך _generateStateTransitions. חיפשתי בכל test ו-integration_test קריאות handleAppLifecycleStateChanged בקבצים שמרכיבים PdfBookScreen / ReadingScreen: רק gestures (תוקן) ו-reading_screen_text_input_focus / selection_keep, שעוברים.
רצפים מהירים: מזעור ושחזור ברצף, ו-PDF שנפתח כשהחלון מוסתר (המצב ההתחלתי hidden, ואז onShow בונה): תקין לפי מקור Flutter.
מקרה קצה שלא משנה למשתמש: אם המסך נוצר כש-lifecycleState עדיין null ואז האפליקציה עוברת ישר ל-paused (אנדרואיד), Flutter קורא onPause ולא onHide, ולכן isVisible נשאר true עד החזרה. אז אין פריימים, התמונות משוחררות ב-didChangeAppLifecycleState, וב-onShow שבחזרה המסך נבנה נכון.
עלות לאחרים: אין מאזין נוסף מלבד ה-listener של המסך עצמו. חלון שני: כל מסך מאזין לבינדינג של האפליקציה, כמו קודם.
אין setting חדש, אין שינוי ויזואלי. בדיקה מקומית ב-Windows אינה נחוצה, אבל אפשר לבדוק Alt+Tab עם PDF פתוח.
להחלטת המתחזקים (מה-BODY): שמירת ההיסטוריה של ReadingScreen בכל inactive.
