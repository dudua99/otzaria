READY
ריפקטור לבקשת Y-PLONI ב-#8307: "חזרה" (עם רשימת המיקומים), "קדימה" והשורות שלהם ב"עוד" נבנים בקוד אחד (readerHistoryItems + ReaderBackButton) לכל תצוגות ספר טקסט (רגילה, צורת הדף, משולבת, חלונית מפוצלת) ול-PDF.
- ענף: fix/pdf-back-history-menu-8234 @ baf0d58a2. נדחף fast-forward מעל fec8a655f, בלי force. 2 קומיטים חדשים: הריפקטור, ובדיקה לקוד המשותף. ה-PR מתעדכן מעצמו.
- כותרת ה-PR לא משתנה: תיקון issue #8234 — רשימת מיקומים קודמים בכפתור החזרה של PDF. Fixes #8234. ב-BODY נוסף הסעיף "קוד משותף לכל תצוגות הקורא".
- נטו שורות ב-lib: 198 נוספו, 202 נמחקו (פחות 4). reader_back_button.dart נמחק. גם _buildHistoryBackButton, _buildHistoryForwardItem ו-_forwardTooltip נמחקו.
- אין שינוי במראה. המפתחות, הנוסחים, הקיצורים ותפריט החץ (אותו showAnchoredAppMenu) נשארו כמו שהיו. לכן לא צילמתי לפני ואחרי. ההבדל שנשאר מכוון: בספר טקסט "חזרה" יכול לעבור ל"עוד" בחלונית צרה, וב-PDF לא (backPriority). זה כמו בראש ה-PR.
- הקוד יושב בקובץ הקיים lib/book_common/view/reading_history_tooltip.dart. בקובץ חדש היו נוצרות התנגשויות חדשות: מול #8309 בשורת ה-import ב-pdf_book_screen, ומול #8306 (modify/delete של library_history_navigation.dart). כתבתי ב-BODY שאפשר לשנות את שם הקובץ אחרי שהם ימוזגו.
- merge-tree מול #8306, מול #8309 ומול dev החדש e34af2750: נקי, כמו לפני הריפקטור. גם בעצים הממוזגים לא נשאר שימוש בשמות שנמחקו.
- בדיקות (flutter test -j 1): pdf_book + text_book/view + text_book/utils + small_screens: בענף 4964/0, ב-fec8a655f 4964/0. test/library: בענף 872/0 עם הבדיקה החדשה (1 מדולגת, קיימת), בבסיס 869/0. flutter analyze על כל הפרויקט נקי. dart format נקי. ui_lint: 0 הפרות חדשות.
- ב-PDF התפריט נבנה עכשיו בפתיחת החץ, כמו בספר טקסט, ולא בכל בנייה של הסרגל. בחירה מתפריט ישן עדיין נדחית ב-takePreviousAt. בנוסף, בחירה מתפריט של היסטוריה אחרת לא מבוצעת.
- אין הגדרה חדשה. לא נגעתי ב-pubspec.lock.
