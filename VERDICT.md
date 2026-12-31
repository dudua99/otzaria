READY
ענף: perf/indexing-3112-b @ ca3764bd4 (שני commit-ים מעל upstream/dev 7c7efc06c). לא להשתמש ב-perf/indexing-3112: ב-commit השני שלו נשארה אזהרת analyze בבדיקה, ולכן נבנה ענף נקי בשם ‎-b (בלי force push).
כותרת: ביצוע: בניית אינדקס הספרייה שולחת התקדמות לכל היותר פעם ב-100ms, ולא לכל ספר
מה: עבודת הבנייה שלחה לחלון הודעת התקדמות לכל ספר (8,372 בבנייה מלאה של v44, חציון 20 בשנייה, שיא 503 בשנייה), וכל אחת הריצה bloc + חיווי עבודה + בנייה מחדש + פריים. עכשיו: הספר הראשון, האחרון, ולכל היותר אחת ב-100ms; בהשהיה נשלח המונה שהוחזק.
מספרים (v44 האמיתית, LibraryIndexJob.start, isolate אמיתי): dev ‏8,372 הודעות; הענף 1,298 / 1,441 / 1,499 (שלוש ריצות); ליבה אחת 1,971. זמן הבנייה 544 מול 546 שניות. commit-ים 40 מול 40.
פירוק זמן הבנייה (הכלי measure32c/index_probe_test.dart ב-wip/fix-speed32c @ 1fae60814): בנייה מלאה 463 שניות על ליבה אחת בפועל; קריאת השורות 64.6 שניות = SQL 21.2 + zstd של האפליקציה 12.8 + utf8/אובייקטים בחבילת המנוע; פריסה 18 שניות נוספות; השאר במנוע.
נדחו (במספרים ב-TABLE.tsv): ויתור על העתקת הפלט של zstd (967 מול 935ms, לא מהיר יותר); _syncNow ו-_readIndexedBooks אחרי כל commit (40 פעמים, 15-28ms ב-isolate אחר: זניח). השאילתה, utf8 והפריסה הם קוד המנוע (מחוץ לתחום, אין שינויי מנוע).
lib: ‎+28/-2 (נטו ‎+26), קובץ אחד: lib/search/seforim/library_index_job.dart. פרמטר חדש לבדיקות בלבד: LibraryIndexJob.progressInterval (@visibleForTesting, כמו buildLinesPerCommit).
בדיקת count: test/search/seforim/library_index_job_test.dart "a build sends the first and the last book, not every book" — בענף עוברת; על dev אינה מתקמפלת (progressInterval לא קיים), ובלי הפרמטר dev שולח 6 הודעות ל-6 ספרים.
שינוי בבדיקה קיימת: library_index_life_test.dart ציפתה להודעה לכל ספר; עכשיו בודקת ראשון, אחרון וסדר עולה (לא תלוי בזמן).
בדיקות: flutter test -j 1 test/search/seforim/ test/indexing/ — ענף +722 ~1 -2, dev +721 ~1 -2; אותן 2 נכשלות בשניהם (תלויות הרשאות קבצים, המכונה רצה כ-root).
analyze + format נקיים על הקבצים שנגעו; ui_lint בלי הפרות חדשות, baseline לא השתנה.
קונפליקטים: אף אחד מ-74 ה-PR הפתוחים לא נוגע בקבצים; merge-tree בלי קונפליקט חדש מול dev.
אין שינוי UI: המונה ממשיך להתעדכן (עד 10 פעמים בשנייה), הספר האחרון והמונה בהשהיה מדויקים. אין הגדרה חדשה.
להחלטת המתחזקים: מרווח של 100ms (קבוע אחד) — אפשר גם 250ms; מתחת ל-100ms אין הבדל שהעין רואה.
QA: להריץ את measure32c/job_probe_test.dart (בתיקיית test/zzprobe, עם PROBE_DB ו-PROBE_OUT, וקישור libzstandard_linux_plugin.so ל-libzstd.so.1 ב-LD_LIBRARY_PATH) על dev ועל הענף; ולבדוק השהיה/המשך/עצירה בחלון אמיתי בזמן בנייה.
