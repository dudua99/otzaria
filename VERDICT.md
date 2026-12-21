READY
QA עצמאי ל-7924. לא נוספו קומיטים: הענף fix/headings-import-db-stored-book-7924 @ 1aba93a242f7d750def7ebef7308c9fecbaed026 (2 קומיטים מעל upstream/dev a1ec75174: בדיקה, תיקון).
כותרת PR: תיקון issue #7924 — כותרות לספר אישי ששמור במסד כעותק עצמאי. Fixes #7924.
שורש אומת: generator.createAndProcessBook שומר ספר txt במסד עם filePath=null, וקליטת הכותרות קראה שורות רק מהקובץ. זו לא נסיגה.
אינדקסים: storedBookLines (selectContentByBookId ORDER BY lineIndex, join+split ב-\n) = מה שהקורא מציג (_readBookTextFromUserBooksDb: getLines(0..totalLines-1) join \n). זה אותו סדר ואותו פיצול.
ספר בודד: הזיהוי לפי שם+גודל+mtime משתמש באותם ערכים שה-generator שומר (stat.size, modified ms) ושה-sync בודק לשינוי. קובצי ה-sidecar רצים אחרי סנכרון הספרים (file_sync_service ~749), ולכן הערכים עדכניים.
מקרים: ספר שהוחזר לדיסק → מסלול הנתיב. PDF/Word לא נשמרים במסד (canStoreLinesInDb=isPlainText). שני ספרים באותו שם → bookFileByTitle עם קטגוריה, ללא שינוי. ספר ששמו שונה → נקלט מחדש בשם החדש. קובץ הגרסאות (versions) עדיין מאתר ספר רק לפי נתיב, מחוץ להיקף ה-issue.
fail-on-base: 3 הבדיקות החדשות נכשלות על dev בשגיאת המדווח ועוברות בענף.
סוויטות -j 1 (test/user_content_import, test/migration + 9 קבצים מייבאים): ענף 745/2 דולגו/2 נכשלו; dev 742/2/5. 2 הכשלונות המשותפים הם chmod כ-root. המספרים זהים לדיווח המפיק.
analyze/format נקיים, ui_lint אין חדשות, pubspec.lock ו-baseline לא שונו.
merge-tree: נקי מול dev ומול 41 ה-PR הפתוחים.
‼ התנגשות מול ענף 7923 (fix/group-import-errors-7923, טרם PR): user_content_importer.dart באותו if. הפתרון: `if (book == null) { errors.add(SettingsMessages.headingsBookNotFound(fileName, title, rows.length)); continue; }` (התנאי של 7924 עם הנוסח של 7923). בדקתי את המיזוג המשולב: analyze נקי, test/user_content_import + ui_snack_error_list_test → 276/276. מי שנפתח שני צריך לפתור כך.
צילומים: לא צולמו. נשאר REAL SHOTS NEEDED ב-BODY, כי הקמת בניית Linux+WPE בקונטיינר הזה ארוכה מדי. המצבים: ספר txt בתיקייה עם "שמירת עותק עצמאי" + כותרות.csv → לשונית הכותרות, לפני (שגיאה) ואחרי (כותרות). מומלץ פריט shots או בדיקה מקומית ב-Windows.
