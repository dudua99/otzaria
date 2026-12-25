READY
ענף: perf/report-dialog-toc-btn-readerB-v2 @ 9fc4d1ef00753c3c477e3f892dbdae16e4b1dd92 (על upstream/dev 5d1510840, 2 קומיטים: בדיקה ואז תיקון)
כותרת PR: תיקון: כתובת השורה בדיווח על טעות בשאילתה אחת מהמסד שבו אומתה השורה (Refs #1692)
הבעיה מ-#8208 (Y-PLONI): העץ שבקורא עלול להיות ישן אחרי עדכון מסד רשמי. הגלגול הזה לא משתמש בעץ של הקורא בכלל:
הכתובת נבנית ב-getLineBreadcrumb (קיים, e37151d46, אותו פלט כמו refFromTocList) דרך DbReadWorker,
עם אותו dbPath ו-bookId שמהם resolveReportSource אימת את השורה. בלי מיפוי/בכשל — העץ, כמו ב-dev. אין מטמון חדש.
lib: ‎+20/-4 (נטו +16), קובץ אחד. בלי הגדרה חדשה, בלי שינוי UI או טקסט.
שחזור הבעיה: test/reports/report_ref_from_source_test.dart — כותרת ששמה שונה במסד אחרי טעינת העץ ← הכתובת מהמסד, 0 קריאות עץ.
שוויון על נתונים אמיתיים v44: 25,631 שורות ב-4 ספרים, 0 הבדלים מול העץ המלא.
מספרים (v44 אמיתי, קריאה ← טופס מוצג, חציון 7, dev/ענף לסירוגין): מיקרופדיה תלמודית 391←139 ו-382←124 מ"ש; ליבה אחת 605←208 ו-630←194.
בדיקות: 21 קבצים — ענף 367/0/0, dev 365/0/0 (20 קבצים). analyze/format/ui_lint נקי. merge-tree מול 38 PR פתוחים — אין התנגשות חדשה.
שחזור המדידה: wip/re8208 @ 0e5c7d90b, probe_re8208/zz_probe2_re8208_test.dart — להעתיק ל-test/ בענף וב-dev,
  להוריד את v44 (seforim-schema7.db.zst.part-000/001) ל-/home/user/realdb/seforim.db, symlink של libzstd.so.1 בשם
  libzstandard_linux_plugin.so ב-LD_LIBRARY_PATH, ו-PROBE_OUT=<file> flutter test test/zz_probe2_re8208_test.dart (ועם taskset -c 0).
  הערה: ה-sha256 של חלקי v44 שהורדו (896855…, dfbd9a…) שונה מזה שבהערות — כנראה הנכס הועלה מחדש; אינדקסי link תואמים לשחרור.
הסביבה: super_native_extensions צריך libgtk-3-dev (apt) כדי ש-flutter test יבנה.
לא נבדק: האפליקציה האמיתית על Linux/Windows (המדידה היא widget test עם המסד האמיתי, אותה פונקציה שהתפריט קורא).
שינוי לא ויזואלי — אין צורך בצילומים.
להחלטת המתחזקים: אין.
