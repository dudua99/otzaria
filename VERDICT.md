READY
ענף: perf/writable-dir-cache-load-library3 @ c2f59b6d3 (על upstream/dev 5d32e38bf), 2 קומיטים: בדיקה (b548cf4be), תיקון (c2f59b6d3).
כותרת PR: ביצועים: בדיקת הכתיבה של תיקיית המסדים נעשית פעם אחת בריצה
מה: AppPaths._writableDatabasesDirectory זוכר תיקייה שנמצאה כתיבה (Set לפי נתיב, רק true). כיוון (ג) של prbody/load-library2-qa. user_books.db נפתח בדיוק באותם זמנים כמו ב-dev, ולכן הבעיה של קישורי משתמש בעלייה לא קיימת כאן.
מונה: user_books + שתי פתיחות של בראשית: ‏5 -> 1 בדיקות כתיבה. lib: ‏+9/-1.
מה מאפס את הזיכרון: נתיב אחר (העברת ספרייה / keyDatabasesPath) נבדק מחדש, ויש לזה בדיקה. תיקייה שאינה כתיבה לא נזכרת, ויש לזה בדיקה.
מגבלה מכוונת (לפי שורת התור, "only true, never false"): תיקייה שהייתה כתיבה ונחסמה באמצע הריצה לא תיפול לאחסון הפנימי עד ההפעלה הבאה. ב-dev המסדים שכבר פתוחים נשארים על הנתיב הישן בכל מקרה (ה-holders פותחים פעם אחת).
בדיקות קשורות (290 קבצים): ענף 5192/17/21, ‏dev 5189/17/20. הכישלונות זהים (root/chmod, קבצי עזר) חוץ מ-flake אחד של tearDown בזמן הרצה מקבילה. empty_library_access_gate_test עבר 5/5 לבד בכל צד.
analyze, format ו-ui_lint נקיים. התנגשויות: 50 PRs פתוחים נבדקו ב-merge-tree, אין התנגשות חדשה. ‏#3036 נוגע ב-app_paths.dart (_personalDatabaseFileNames, hunk אחר), ממוזג נקי.
ל-QA: (1) לשחזר את המונה: flutter test test/data_providers/book_database_resolver_test.dart --plain-name 'שתי פתיחות' (dev: ‏5); (2) לוודא שתיקייה חסומה עדיין נופלת לאחסון הפנימי ומעתיקה את המסדים; (3) העברת ספרייה בהגדרות: user_books.db / personal_notes.db נפתחים בתיקייה החדשה.
לא נבדק באפליקציה אמיתית. אין שינוי בממשק, ולכן אין צורך בצילומים.
