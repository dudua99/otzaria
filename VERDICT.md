READY
מוזג dev לתוך feat/companion-urim-tumim-6675 בקומיט מיזוג (בלי rebase ובלי force). ראש חדש: e0b8e10ae24268911e53afe302aa6fe98312ba0d
(על 6159405dd; קומיט ה-flake של Y-PLONI נשמר).
פתרון ההתנגשות (על המבנה הדו-כיווני של dev, 240eb6605/f3fd68ff0):
- kCompanionBookTitles: נוספו אורים→תומים וכרתי→פלתי אחרי זוג פרי מגדים; _kPartnerBookTitles של dev מוסיף את הכיוון ההפוך.
- _kCompanionBookLabels: תוויות לשני הצדדים — אורים/תומים/כרתי/פלתי.
- לא נוספו ל-_kHeadingSyncedTitles: עוקבים לפי קישורי בסיס.
- בבדיקה: נשמרו כל בדיקות dev; לבדיקת #6675 נוספו partnerTitleOf מהספר המשני, התווית הקצרה של הראשי (שמוצגת בספר המשני), ו-syncsByHeadings=false.
בדיקות:
- companion_books_test על dev: 25 עברו, 1 נכשלה; בענף 26 עברו.
- test/text_book/companion + alt_toc_marker: ענף 69/1 דולגה/0 נכשלו; dev 68/1/0.
- test/text_book + active_pane_test: ענף 3514/2/1, dev 3514/2/0. הכישלון: page_shape_super_commentary_wait_test (LoadingIndicator בזמן ששתי ריצות רצו במקביל) — עובר בהרצה חוזרת לבד 9/9; לא נוגע בקוד נלווים.
analyze/format נקיים; ui_lint 0 חדשות. merge-tree מול dev נקי; מול 70 PR פתוחים — אין התנגשות חדשה.
Flutter 3.50.1 (גרסת ה-CI ב-dev כעת; pubspec דורש >=3.50.1).
BODY.md: גוף ה-PR המלא המתוקן — הפסקה על הכפתור (עכשיו דו-כיווני, תוויות לשני הצדדים, אין סנכרון כותרות) ופרק הבדיקות עודכנו; השאר כמו שהיה.
