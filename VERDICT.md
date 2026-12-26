READY
ANDROID-LOCAL-CHECK: כמו ב-prbody/8231-fix: Android Studio, אמולטור API 34 וגם API 26, ‏flutter build apk --debug. צריך לוודא שהבנייה המלאה עוברת: כאן נבדק רק קומפילציה של הקוד החדש מול stub. מעתיקים ל-Download קובץ .otzplugin (למשל assets/bundled_plugins/otzaria.plugins_directory.otzplugin) ופותחים אותו מ-Files ומההורדות: אוצריא צריכה להופיע ב"פתח באמצעות", ובבחירה נפתח דיאלוג ההתקנה עם ההרשאות. בודקים כשהאפליקציה סגורה וכשהיא פתוחה. כשהיא פתוחה צריך לבדוק במסך האפליקציות האחרונות שלא נפתח מופע שני של אוצריא בתוך המשימה של Files (launchMode=singleTop, כמו בקישורי otzaria:// הקיימים). לוודא שקובץ jpg לא מפעיל התקנה. סוגרים בחזור, פותחים מהאחרונות, ובודקים שדיאלוג ההתקנה לא חוזר.
QA עצמאי (00-W2) של fix/plugin-open-with-android-8231 @ 804c30b85d9: ללא commit נוסף, ה-HEAD לא השתנה.
- issue #8231 פתוח, ואין PR פתוח שמכסה אותו. מקור הפער אומת: 71e918b8c (Windows/Linux) ו-38dac85b6 (macOS) הוסיפו שיוך קבצים רק למחשב. במניפסט של אנדרואיד יש רק otzaria:// ‏(d8f82941c).
- כשל על הבסיס: הבדיקה החדשה ב-dev ‏29ee380c6 נותנת ‎+1 -2, ובענף 3/3.
- בדיקות קשורות (קובץ חדש, external_uri_router, external_activation_channel/queue, test/macos), ‏-j 1: ענף ‎+214 ~1 -0. בסיס ‎+212 ~1 -2.
- JUnit של IncomingPluginFile רץ אצלי שוב ב-Gradle (kotlin-jvm 2.4.21): ‏3/3.
- הקוד החדש של MainActivity, מועתק כמות שהוא ל-stub שיורש מ-Activity, מתקמפל מול android 4.1.1.4. כלומר ה-API שבשימוש קיים (ContentResolver, OpenableColumns, Cursor.use, Handler/Looper).
- סקירת הקוד: אין שינוי ב-lib/. הנתיב עובר את אותה בדיקה ב-ExternalUriRouter (‏_untrustedPathRejection + סיומת .otzplugin, ללא תלות ברישיות, כמו fileName ב-Kotlin). כל פתיחה מועתקת לתיקייה משלה, ופתיחה מהירה שנייה לא דורסת. בהפעלה קרה הקישור נכנס ל-pendingActivationUris ו-Dart מושך אותו. כשהאפליקציה פתוחה הוא נשלח ב-invokeMethod. configChanges מכסה סיבוב מסך, ולכן אין ייבוא כפול. ה-intent של otzaria:// לא משתנה: extractActivationUriString מחזיר null ל-content.
- הנקודות שחוזרות בסקירות של Y-PLONI: אין הסקה מרשימה. אין מצב שני שמתחרה. ‏octet-stream מציג את אוצריא גם לקבצים לא מוכרים, וזה רשום בהחלטות. הפעלה מחדש מהאחרונות עם אותו intent תציג שוב את הדיאלוג, כמו בקישורי otzaria:// הקיימים. זה לא חסם, ונכלל בבדיקה המקומית.
- analyze ו-format נקיים. אין שינוי ב-lib, ולכן ui_lint לא רלוונטי. merge-tree נקי מול dev ומול כל ה-PR הפתוחים, בלי התנגשות חדשה.
- כותרת ה-PR: תיקון issue #8231 — "פתח באמצעות" אוצריא לקובצי תוסף באנדרואיד. Fixes #8231.
- להחלטת המתחזקים, כמו בגוף ה-PR: octet-stream, ו-iOS שלא נכלל.
- לא חזותי.
