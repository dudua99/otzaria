NOT READY
NEEDS REPORT: בדוח/ב-errors.txt של המדווח (אחרי הבנייה מחדש עם "5 שגיאות") לקרוא את הקטע "=== Indexing failures …" של אותה ריצה: לכל כשל Kind / Retryable / Book / Path / Error. ובנוסף ב-records.txt ו-errors.txt מ-12.12 ועד הבנייה מחדש: ריצות "Indexing failures" קודמות (במיוחד Kind=crashedApp/unreadableDocument/permissionDenied, כי ספר כזה מקבל סמן ריק ולא נבדק שוב), "Search Index Books Read Failure", "Search Index Open Failure", וריצות שבוטלו או נקטעו.

מחקר על upstream/dev a30fecf4d ועל 0.9.98.3+809. לא נמצא מסלול קוד מוכח שבו ספר רשמי תקין נשאר חסר באינדקס בלי שגיאה, ולכן אין תיקון.
(ב) מה הן "5 השגיאות" ואיפה הן מוצגות: אלה כשלי אינדוקס פר-ספר (IndexingFailure). המקור הוא indexing_run_result.dart: partialPdf, passwordProtected, pdfUnsupported, permissionDenied, unreadableDocument, crashedApp, timeout, engineWrite, unknown.
- בהגדרות > ספרייה > אינדקס חיפוש מוצג רק מספר: "האינדוקס הושלם עם {count} בעיות; הפרטים נשמרו ביומן השגיאות" (library_settings_tab.dart:836).
- בסוף הריצה מוצגת הודעה עם שם הספר הראשון, ולחיצה עליה פותחת את errors.txt (main_window_screen.dart:3524, LibraryMessages.indexingCompleted).
- ב-errors.txt כל כשל מופיע עם שם הספר, הנתיב והשגיאה (IndexingFailureReporter).
- כשל זמני (timeout/engineWrite/unknown) משאיר את הספר לא מאונדקס, והוא מנוסה שוב בריצה הבאה. כשל קבוע מקבל סמן ריק באינדקס (_markPermanentFailure), ואחר כך הספר לא נבדק שוב ולא מופיע בחיפוש עד איפוס. אין לזה חיווי נוסף אחרי הריצה ההיא.
- עם 17,578 ספרים אישיים ו-10,632 PDF, הכשלים הם כנראה קבצים אישיים. את זה רק errors.txt יכול לאשר, ולא הסקתי את זה.
(א) למה האינדקס היה חסר בלי הודעה: בדקתי את המסלולים, ואף אחד מהם לא מוכח אצל המדווח. הפירוט ב-NOTES.md.
- ריצת 12.12 (669/669, Failures 0) לא הייתה ריצה מלאה. זו הייתה עבודה על הספרים שחסרו או השתנו.
- StampChangeDetector מסמן כשינוי כל ספר עם חותם אפס או חותם שונה.
- אחרי קריסה, IndexingCrashCanary מאשים ספר אחד בלבד (crashedApp, סמן ריק).
- אותו פרופיל מחשב כמו #7676 (allUsers, C:\ProgramData\otzaria\index, Build 26300). שם הוכח שכשל בקריאת רשימת הספרים מטופל לא נכון (PR #7788). כאן עדיין לא ברור אם זה אותו כשל.
(ג) אין פגם מוכח לתיקון. אפשרות להחלטת המתחזקים: להציג בהגדרות את רשימת הספרים שלא אונדקסו, עם "נסה שוב" לכשלים קבועים, במקום "הפרטים ביומן". זה שינוי UI, לא באג, ובלי הגדרה חדשה.
שאלה למדווח, אם אין דוח חדש: מה כתבה ההודעה בסוף הבנייה מחדש (שם הספר), ואם אפשר, לצרף את errors.txt.
אין ענף קוד ואין PR. תביעה: claim/fix-7671r2.
