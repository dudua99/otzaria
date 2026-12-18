READY
QA בלתי תלוי של 7676r2 (worker 00-D). ענף fix/indexed-paths-read-failure-7676-r2 @ bd489aea0 — ללא שינוי, לא נדחפו קומיטים.
כותרת PR: תיקון issue #7676 — כשל בקריאת רשימת הספרים אינו סוגר את המנוע · Refs #7676 (מחליף את #7741).
שלוש נקודות הסקירה של Y-PLONI אומתו בהרצה שלי, עם מנוע Tantivy אמיתי:
(1) CheckIndexStatus בעלייה — נכשל על הראש הישן (lib של 8b260a76d = 5c29eff9f+dev) ב-"Bad state: Reading the indexed books from the index failed" מתוך ה-handler; עובר בענף (IndexingComplete, בלי חריגה).
(2) DeferIndexing שומר שינוי בספר קיים בזמן כשל קריאה, ואחרי ההתאוששות hasUnindexedBooks=true — נכשל על הראש הישן, עובר בענף.
(3) עדכון הספרייה בעלייה: ב-_runStartupLibraryUpdate רק requiresManualReindex ו-hasUnindexedBooks ממתינות לפני StartLibraryUpdate; הבדיקה מכסה בדיוק את שתיהן (נכשלת על הישן בזריקה, עוברת בענף). לא הוספתי בדיקת widget של MainWindowScreen — הכיסוי ישיר לשתי הקריאות היחידות שקודמות לאירוע.
קובץ הבדיקה: בענף 5/5 עוברות; על הראש הישן 1 עברה, 3 נכשלו (הבדיקה של סבב 1 שמשתמשת ב-API החדש indexedBooksReady הוסרה מהעותק).
מבנה: הפרדה בין זמינות המנוע (engine נפתח) לבין מוכנות הרשימה (isInitialized + indexedBooksReady עם ניסיון חוזר) — זה הכיוון שהמתחזק ביקש, לא טיפול נקודתי בחריגה. כש-isInitialized=false החיפוש לא נחסם (isSearchBlockedByMissingIndex), והשאילתה רצה על המנוע הפתוח.
runIndexing זורק StateError רק אחרי שמירת השינויים, והחריגה נתפסת ב-_runIndexing של ה-BLoC (IndexingError).
בדיקות קשורות -j 1 (79 קבצים): ענף 2531 עברו / 2 דולגו / 0 נכשלו; upstream/dev (78) 2526 / 2 / 0.
dart format נקי (10 קבצים), flutter analyze על הקבצים שנגעו נקי, ui_lint --check תקין (0 חדשות; baseline לא השתנה).
merge-tree מול upstream/dev 1ac6201a7 נקי. כל ה-PR-ים של upstream (מ-#7000, לא ממוזגים) שנוגעים באותם קבצים: #7572, #7741 — אין קונפליקט חדש. (api.github.com חסום — מצב open/closed לא נבדק; נבדקו כל הראשים הלא ממוזגים.)
אין הגדרה חדשה; אין שינוי ויזואלי — אין צורך בצילומים.
הערות קטנות (לא חוסמות): במצב כשל מתמשך isInitialized=false גם מדלג על releaseMemoryIfInitialized ועל preparePdfWordHighlightPattern (הדגשת מילה ב-PDF) עד שהקריאה מצליחה; ב-dev באותו מצב החיפוש כולו נחסם, כך שזה שיפור נטו. מרוץ תאורטי: ניסיון חוזר של indexedBooksReady שרץ בזמן החלפת נתיב האינדקס יכול להוסיף ל-indexedFilePaths רשימה של המנוע הקודם (דורש כשל מתמשך + החלפת אינדקס באותו רגע).
להחלטת המתחזקים (מהמבצע): כשהרשימה לא נקראה hasUnindexedBooks=false (IndexingComplete) ו-runIndexing נכשל ב-IndexingError אחרי ששמר את השינויים — במקום בנייה מחדש של כל האינדקס.
בדיקה מקומית ויזואלית: לא נדרשת.
