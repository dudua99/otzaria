## מה היה שבור

ב-Windows,‏ Linux ו-macOS לחיצה על קובץ `.otzplugin` פותחת את אוצריא ומתקינה את התוסף. באנדרואיד אוצריא לא מופיעה ב"פתח באמצעות" של קובץ תוסף (#8231).

## הסיבה

המנגנון נוסף ב-71e918b8c (Windows/Linux) וב-38dac85b6 (macOS). באנדרואיד המניפסט רשם רק את הסכמה `otzaria://`, ואין בו `intent-filter` לקבצים. גם `MainActivity` העבירה ל-Dart רק קישורי `otzaria://`.

## התיקון

- **`AndroidManifest.xml`**: נוסף `intent-filter` של `VIEW` ל-`content://` ו-`file://` עם `application/x-otzaria-plugin` ו-`application/octet-stream`. אנדרואיד לא מכירה את הסיומת `.otzplugin`, ולכן מנהלי קבצים, הורדות ומסנג'רים שולחים בדרך כלל `application/octet-stream`.
- **`MainActivity.kt`**: אם שם הקובץ (`OpenableColumns.DISPLAY_NAME`) מסתיים ב-`.otzplugin`, הקובץ מועתק ברקע למטמון של האפליקציה. אחר כך הוא נמסר ל-Dart כ-`otzaria://plugin/install-local?path=<copy>`. זה בדיוק המסלול של שאר מערכות ההפעלה: אותה בדיקת נתיב ב-`ExternalUriRouter`, אותו מצב סייפר ואותו דיאלוג התקנה. אם הקובץ אינו קובץ תוסף, לא קורה כלום.
- **`IncomingPluginFile.kt`** (קוד Kotlin בלי קריאות אנדרואיד): לוקח מהשם רק את הרכיב האחרון ודוחה תווי בקרה. כל פתיחה מועתקת לתיקייה משלה, כדי שפתיחה שנייה לא תדרוס קובץ שעדיין מותקן. תיקיות בנות יותר מיממה נמחקות. גם בניית הקישור נעשית כאן.
- `docs/deep_links.md`: נוספה שורה על המסלול.

שאר מערכות ההפעלה (לבקשה בתגובה): ב-Windows (`windows/runner/main.cpp` והרישום ב-`plugin_protocol_registration_service.dart`), ב-Linux (רישום MIME ו-desktop וגם `supported_mime_type` בחבילות deb/rpm) וב-macOS (`CFBundleDocumentTypes` ו-`AppDelegate.application(_:open:)`) השיוך כבר קיים. ב-iOS אין שיוך קבצים, ואין בכלל טיפול בפתיחה חיצונית ב-`AppDelegate`. ה-PR הזה לא נוגע ב-iOS.

Fixes #8231

## להחלטת המתחזקים

- `application/octet-stream` גורם לאוצריא להופיע ב"פתח באמצעות" גם לקבצים אחרים מסוג לא מוכר. בלעדיו ה"פתח באמצעות" כמעט לא יעבוד, כי מעט אפליקציות שולחות את סוג ה-MIME של אוצריא. קובץ שאינו `.otzplugin` פשוט נפתח באפליקציה בלי פעולה.
- iOS: אין שם שיוך קבצים. אם רוצים אותו, זו עבודה נפרדת (`CFBundleDocumentTypes` ומסירת קבצים ל-Dart ב-`AppDelegate`).

## בדיקות

- `test/android/plugin_file_open_with_test.dart` (חדש, בדיקת חוזה כמו `test/macos/*`): על dev ‏1 עובר ו-2 נכשלים (אין `intent-filter` לקובץ תוסף, ו-`MainActivity` לא מעבירה אותו). בענף 3/3 עוברים. הבדיקה השלישית מוודאת ש-`ExternalUriRouter` מפענח את הקישור שה-Activity בונה (רווחים, עברית, סוגריים) לנתיב המדויק.
- `android/app/src/test/.../IncomingPluginFileTest.kt` (JUnit): ‏3/3 עוברים. הרצתי ב-Gradle עם Kotlin 2.4.21 ב-JVM.
- QA עצמאי: אותו JUnit רץ שוב ב-Gradle (kotlin-jvm 2.4.21): ‏3/3. הקוד החדש של `MainActivity` (`importPluginFileIfNeeded`, `displayName`, `deliverActivationUri`) הועתק כמות שהוא למחלקת stub שיורשת מ-`android.app.Activity`, והתקמפל מול ה-API של אנדרואיד (`com.google.android:android:4.1.1.4`). בנייה מלאה של ה-APK לא נבדקה.
- `flutter test -j 1` על קובץ הבדיקה החדש, `test/core/external_uri_router_test.dart`,‏ `external_activation_channel_test.dart`,‏ `external_activation_queue_test.dart` ו-`test/macos`: בענף ‎+214 ~1 -0. ב-dev (29ee380c6, עם קובץ הבדיקה החדש) ‎+212 ~1 -2. שתי הבדיקות שנכשלות על dev הן של ה-issue.
- `dart analyze` ו-`dart format` על קובץ הבדיקה: נקי. אין שינוי ב-`lib/`.
- על מכשיר: לא נבדק. במכונה שלי אין Android SDK ואין KVM. צריך לבדוק לפני מיזוג: בנייה, פתיחת קובץ `.otzplugin` ממנהל הקבצים, מההורדות ומוואטסאפ/טלגרם, ולוודא שדיאלוג ההתקנה נפתח.

<!-- SUITE -->
