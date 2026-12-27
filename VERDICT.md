READY
QA בלתי תלוי של הריפקטור לבקשת Y-PLONI ב-#8307 (prbody/8307r-fix). לא נדחפו קומיטים: הענף נשאר fix/pdf-back-history-menu-8234 @ baf0d58a2.
- כותרת ה-PR לא משתנה (תיקון issue #8234 — רשימת מיקומים קודמים בכפתור החזרה של PDF), Fixes #8234. BODY.md = ה-BODY של prbody/8307r-fix בלי שינוי.
- ריפקטור, אין בדיקה שנכשלת בבסיס: המטרה היא אפס שינוי בהתנהגות. קראתי את הדיף fec8a655f..baf0d58a2 שורה אחר שורה:
  - PDF: history.last == previous.first (PdfLocationHistory), אז היעד, ה-tooltip ומצב החץ זהים. הסרגל החיצוני מאזין ל-loaded, navigationHistory ו-outline, ולכן כפתור החזרה מתעדכן גם כשהמתאר נטען (קודם היה לו מאזין משלו).
  - ל"חזרה" ב-PDF נוסף menuAction, אבל הפריט critical ולא מתקפל, אז השורה ב"עוד" לא מופיעה. בספר טקסט backPriority=normal כמו קודם.
  - החץ עובר מ-entries+onSelected ל-onArrowPressed: אותו showAnchoredAppMenu, אותו offset. ההבדל היחיד: עכשיו יש בדיקת mounted ו-identical(history), ורשימה ישנה עדיין נדחית ב-takePreviousAt.
  - המפתחות reader-/pdf- back-/forward-location והנוסחים נשארו. לא נשאר שימוש בשמות שנמחקו (git grep, גם ב-integration_test).
- בדיקות משלי (לא נדחפו): (1) הורה שנבנה מחדש עם closure חדש ל-place, בלי שינוי בהיסטוריה (המתאר של PDF נטען), מעדכן את ה-tooltip. (2) התפריט: התוויות בסדר, הבחירה מעבירה את האינדקס הנכון, והחלפת ההיסטוריה כשהתפריט פתוח מבטלת את הבחירה. 2/2 עוברות.
- flutter test -j 2 על test/pdf_book test/text_book/view test/text_book/utils test/navigation/small_screens test/library test/book_common: בענף 6422 עוברות, 1 מדולגת (קיימת), 0 נכשלות. בבסיס fec8a655f: 6419 עוברות, 1 מדולגת. ההפרש הוא 3 הבדיקות החדשות. בבסיס נכשלה פעם אחת pdf_navigation_during_page_measurement_test, בזמן ששתי סוויטות רצו במקביל. לבד היא עברה 3/3 בבסיס ו-3/3 בענף, כלומר הבדיקה לא יציבה ולא קשורה לשינוי.
- dart analyze על הקבצים שנגעו בהם: נקי. dart format: נקי. ui_lint --check: 0 חדשות.
- merge-tree מול upstream/dev e34af2750: נקי. מול כל ה-PRים מ-#8150 ומעלה שעוד לא מוזגו ונוגעים ב-pdf_book_screen/text_book_screen/reading_history_tooltip/reader_back_button (#8156 #8157 #8306 #8309 #8318 #8319 #8320 #8335 #8337): אין התנגשות חדשה.
- לתיאום: wip/fix-8331 (784899f1b, בעבודה) משנה את lib/text_book/view/widgets/reader_back_button.dart, והריפקטור מוחק את הקובץ, אז יש התנגשות modify/delete. כדאי להעביר את התיקון של #8331 ל-_ReaderBackButtonState._showHistory המשותף ב-reading_history_tooltip.dart. כך הוא יחול גם על PDF, כפי ששורת התור של 8331 מבקשת.
- אין הגדרה חדשה, pubspec.lock לא השתנה. אין שינוי במראה, אז אין צורך בבדיקה ויזואלית מקומית.
