READY
ענף: perf/user-books-on-miss-load-library2 @ 7cfd21a78 (על upstream/dev 5d32e38bf), 3 קומיטים: בדיקה, תיקון, פורמט (dart format הוסיף שורה ריקה אחרי import ב-book_locator.dart — חובה ל-CI).
כותרת PR: ביצועים: user_books.db נטען רק כשהספר לא נמצא במסד הרשמי
מה: מועמדי המסדים ב-BookDatabaseResolver הפכו ל-Stream עצל; user_books.db (ובדיקת הכתיבה isDirectoryWritable של תיקיית המסדים, #1031 / a2b61009f) נטען רק כשהרשמי לא מצא. סיבת השורש: _loadRepositoryCandidates בנה את כל הרשימה מראש (5442d5d58).
מונה: פתיחת ספר רשמי (getBookTocFromDb + enrichHeCategories) — כתיבות probe ‏2 -> 0, בדיקות user_books.db ‏2 -> 0. בדיקת ספירה דטרמיניסטית דרך IOOverrides, נכשלת על dev (Actual: <2>).
זמן: לפי מדידת הרכז ב-Windows 11 SSD ‏p50 2.8 / p90 3.6 / max 18 ms לבדיקה => ~5.6 ms לפתיחה (p50). לא נמדד מחדש באפליקציה האמיתית בריצה זו — המונה הוא המדד.
lib נטו: +49 / -47 (+2). אין הגדרה חדשה, אין שינוי UI.
קוראים: resolveBook, BookLocator._findBookInDatabaseByCategory, DatabaseLibraryProvider.getLinkContentLines (כולם ב-await for, אותו סדר; legacy נבדק אחרי כל המועמדים כמו קודם). db_read_worker ובדיקות משתמשים ב-resolveBookInCandidates עם List — לא השתנה.
throwIfUnavailable: הרשמי נטען לפני בדיקת isClosedForExternalWrite כמו קודם (initialize ממתין לכתיבה חיצונית).
בדיקות קשורות (70 קבצים): ענף 1090/3/4, dev 1088/3/4; 4 הכישלונות זהים (root: תיקייה חסומה) ולא קשורים.
analyze מלא נקי, format נקי, ui_lint בלי הפרות חדשות.
התנגשויות: 46 PRs פתוחים נבדקו; #7939 ו-#8282 נוגעים ב-database_library_provider.dart — merge-tree נקי.
ל-QA: (1) ספר אישי / ספר מתיקייה מותאמת נפתח ומוצג (נופל ל-user_books); (2) קישור לספר אישי בחלונית הקישורים (getLinkContentLines); (3) ספר ממסד מצורף בשם זהה לרשמי; (4) ספר רשמי ששמו שונה (officialBookTitleRenames); (5) ספירת probe באפליקציה אמיתית אם אפשר (wip/fix-load-library @ e656c27, loadlib_test.dart).
