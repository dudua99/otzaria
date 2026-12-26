READY
ANDROID-LOCAL-CHECK: Android Studio, אמולטור API 34 (וגם API 26). מבנים את הענף (flutter build apk --debug), ומעתיקים ל-Download קובץ .otzplugin (למשל otzaria.plugins_directory.otzplugin מ-assets/bundled_plugins). פותחים אותו מ-Files/הורדות: אוצריא צריכה להופיע ב"פתח באמצעות", ובבחירה צריך להיפתח דיאלוג ההתקנה עם הרשאות התוסף. בודקים פעם כשהאפליקציה סגורה ופעם כשהיא פתוחה. לוודא שקובץ jpg לא מפעיל התקנה. ‼ MainActivity.kt לא קומפל כאן (אין Android SDK), צריך לוודא שהבנייה עוברת.
- ענף: fix/plugin-open-with-android-8231 @ 804c30b85d (2 קומיטים מעל upstream/dev 29ee380c6)
- כותרת ה-PR: תיקון issue #8231 — "פתח באמצעות" אוצריא לקובצי תוסף באנדרואיד
- הסיבה: המניפסט רשם רק את otzaria://. השיוך לקבצים נוסף רק למחשב (71e918b8c, 38dac85b6).
- התיקון: intent-filter ל-content/file עם x-otzaria-plugin ו-octet-stream. MainActivity מעתיקה קובץ .otzplugin למטמון ומוסרת otzaria://plugin/install-local, אותו מסלול כמו במחשב.
- בדיקות: חוזה Dart על dev ‏1 עובר / 2 נכשלים, בענף 3/3. ‏JUnit של IncomingPluginFile ‏3/3. בדיקות ה-router, הערוץ, התור ו-macos: ‏211 עוברים ו-1 מדולג, גם בענף וגם בבסיס.
- התנגשויות: רק #3036 נוגע באותם קבצים (docs/deep_links.md). ‏merge-tree נקי, אין התנגשות חדשה.
- לא חזותי, אין צורך בצילומים.
- להחלטה: octet-stream מציג את אוצריא גם לקבצים לא מוכרים אחרים. iOS בלי שיוך קבצים בכלל, וזה לא נכלל כאן.
