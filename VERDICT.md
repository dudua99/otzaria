NOT READY
NEEDS REPORT: בדוח של #7676 (0.9.98+99803, allUsers, C:\ProgramData\otzaria\index), ב-diagnostics.json בחלק של אינדקס החיפוש (TantivyDataProvider.collectDiagnostics): temporaryFallback (true = הפתיחה נכשלה והמנוע רץ על אינדקס זמני ב-%TEMP% שנזרק בכל הפעלה — מתאים בדיוק ל"נבנה ונעלם"), compatibility + requiresRebuild (סטטוס שמחייב בנייה מחדש → גם הוא פותח אינדקס זמני), resetFailed, indexedBooksStatus (loaded/failed) ו-cachedIndexedBooks, ו-load (שלבי openIndex / openTemporaryIndex / compatibility ומי מהם נכשל). ב-errors.txt: רשומות "Search Index Open Failure" (עם Index path) ו-"Search Index Reset Failure", וכל שגיאת גישה (os error 5 / Access is denied) על C:\ProgramData\otzaria. ואם אפשר מהמדווח: האם יש לצד index תיקיות index_corrupted_* / index_new_*, והאם הקובץ C:\ProgramData\otzaria\.engine_init_started קיים.

למה אין תיקון בלי זה (נבדק על upstream/dev e9d50c3de):
- indexedFilePaths לא נשמר בשום הגדרה; הוא נקרא בכל הפעלה מהאינדקס עצמו (TantivyDataProvider._loadIndexedFilePaths → engine.getIndexedFilePaths). כלומר "האינדקס לא קיים" בכל הפעלה = המנוע נפתח על תיקייה אחרת/ריקה, לא בעיית שמירה של רשימה.
- יש לפחות ארבעה מסלולים שמובילים לזה, והקוד לא מאפשר להבחין ביניהם בלי הדוח:
  1. פתיחת האינדקס בדיסק נכשלת (הרשאות כתיבה ב-ProgramData למשתמש שאינו יוצר התיקייה, נעילה של אנטי-וירוס) → _openTempFallbackEngine (תיקייה זמנית). 
  2. בדיקת התאימות מחזירה סטטוס rebuild-required → גם כן אינדקס זמני.
  3. סנטינל .engine_init_started נשאר (התוכנה נסגרת בכוח בזמן פתיחת המנוע) → אחרי שני כשלונות האינדקס מוזז ל-index_corrupted_* ונבנה מחדש.
  4. שינוי שם נכשל → index_new_<זמן> — נתיב חדש בכל הפעלה.
- ב-dev יש תיקונים קרובים אחרי גרסת המדווח (7159d0a2a — ניסיון חוזר אחרי כשל פתיחה; 4570b7e45 #7048 — איפוס שנכשל), אבל אף אחד לא מטפל במפורש באחד המסלולים האלה כשהוא חוזר בכל הפעלה, ולכן אי אפשר לקבוע ALREADY FIXED.
- הבוט שלח למדווח 4 שאלות (17.12 12:59Z) — התשובות עונות בדיוק על 1/3 (אנטי-וירוס, סגירה בכוח, index_corrupted).
- records.txt: ריצה שנייה (16.12) של 383 שנ' מול 8657 שנ' בראשונה, שתיהן 8270 ספרים — ייתכן שהשנייה רצה על אינדקס זמני/חדש עם מטמון חם; לא מוכח.

ענף: לא נוצר (אין קוד). Refs #7676.
