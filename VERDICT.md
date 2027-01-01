READY
ענף refactor/func44 @ 9bd3c5dee ללא שינוי (לא נדרש commit של QA). בסיס 24821bcca = refactor/func43 @ 5b32e57c7 + מיזוג refactor/split40 @ af454e4d2.
כותרת PR מוצעת: איכות קוד: שלוש מתודות ארוכות נוספות מפורקות למתודות פרטיות (func44). אין issue (בלי Fixes/Refs), מיועד ל-PR המאוחד של ארגון הקוד.
קראתי את שלושת ה-commits שורה אחר שורה: העברה בלבד.
- requestPermissions: ענף אנדרואיד זהה. ב-iOS/macOS ‏_requestApplePermissions מחזירה null רק כשאין מימוש לפלטפורמה, ואז הקוד ממשיך ל-"true" כמו קודם. חריגה עדיין מחזירה false ומאפסת את _permissionsGranted.
- _readPage: אותו סדר: תנאי הטקסט (כולל createFunction), מסנן הספרים, תנאי האפשרויות, ספירה, החזרה מוקדמת, SELECT, ורק אחריו בניית ה-RegExp של הקטע ב-_readHits. options ב-_encodedBookFilter הוא request.options, כמו המשתנה המקומי הקודם.
- _facetsForName: _exactTitleMatches מחזירה את אותה רשימה (הקטגוריות נבדקות רק כשנמצא ספר). _fuzzyMatches משתמשת רק בפרמטרים ובשדות books/categories. withAuthor עוטף את התוצאה כמו קודם.
בדיקות קשורות (test/personal_notes, test/search, test/tools/calendar, test/book_aliases + plugin_system_bloc_uninstall_notifications_test + plugin_bridge_notification_id_test), ‎flutter test -j 4:
- ענף: ‎+3815 ~19 -2; בסיס: ‎+3815 ~19 -2. אותם שני כישלונות בשניהם (library_index_life_test: "an index that could not be removed...", "an update that failed..."), בדיקות הרשאות שנכשלות רק כ-root. כמשתמש רגיל על הענף: ‎+46, הכול עובר.
flutter analyze (כל הפרויקט): No issues. dart format על שלושת הקבצים: 0 שינויים. ui_lint_cli --check: 0 חדשות, baseline לא השתנה. pubspec.lock לא השתנה.
merge-tree מול upstream/dev 1eb40eb62: נקי. 78 ה-PR הפתוחים (01.01): אותה תוצאת merge-tree מול הבסיס ומול הענף, ואף אחד מהם לא נוגע בשלושת הקבצים. אין התנגשות חדשה.
סעיף 8 של QA.md (snapshot, רצפים מהירים, חלון שני וכו'): לא רלוונטי, כי אין שינוי התנהגות.
הערה קטנה, לא חוסמת: ב-_exactTitleMatches התנאי "scopes == null ||" מיותר, כי inScope כבר בודק את זה. כך היה גם לפני ההעברה, ולכן לא נגעתי.
אין שינוי חזותי ואין הגדרה חדשה. אין צורך בבדיקה חזותית מקומית.
