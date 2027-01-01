## QA של fresh0101d
QA עצמאי של הסקירה fresh0101d: התקלה היחידה (#8239) אומתה. אין קוד ואין ענף חדש.
- wip/freshd-1 ‏40d1bcd9c (dev ‏1c6c0fe91 + בדיקה אחת): ‎+25 -1. הבדיקה נכשלת רק ב-expect(availability.stagedDataFound, isTrue) ‏(Actual false), כמו בדיווח.
- המנגנון נכון. fbd06500e (#8239) הוסיף ל-semantic_data_panel.dart את `ready when canDownload` (‏canDownload = !offline || stagedDataFound), ובשלב ready הדגל בא מ-_hasStagedUpdate(). הפונקציה בודקת רק את _staged (OXV הישן). ענף needsDownload שלידה כן בודק _preparedMirror(verify: false) כש-_vectorsUpdate != null. לפני #8239 הכפתור הוצג בשלב ready תמיד, ולכן זו רגרסיה של #8239.
- ניסיון תיקון מקומי (לא נדחף): בשלב ready, כש-_vectorsUpdate != null, ‏stagedDataFound = ‏_vectors?.libraryVersion != await _libraryVersion() && await _preparedMirror(verify: false) != null. עם הניסיון, semantic_keyed_update_test + semantic_data_panel_offline_test: ‎+37, כולל הבדיקה החדשה.
- התנאי על גרסת הספרייה הכרחי. ‏_performKeyedJob מוחק סט מוכן של הגרסה שכבר מותקנת (_removePrepared) ולא מתקין אותו. לכן בלי התנאי יוצג "התקן" שלא עושה כלום.
- PR פתוחים: ‏#8510 שלנו (פיצול, העברה בלבד) נוגע ב-semantic_search_repository.dart. ‏#8641 ו-#8346 לא נוגעים בקבצים האלה. אין PR פתוח שמתקן את זה. ‏#8173 סגור.
- את חמשת החשדות שנפסלו קראתי רק בתיאור, ולא אימתתי אותם מחדש.
המשך מוצע: שורת תור לתיקון (ענף fix/semantic-offline-prepared-keyed, הבדיקה של freshd-1 כקומיט ראשון, ו-merge-tree מול #8510).
<!-- SUITE -->
