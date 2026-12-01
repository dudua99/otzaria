# #4888 קבלת הראשות באנדרואיד
filed: 2026-11-11 by OtzariaBot | labels: from-forum | assigned: Y-PLONI | milestone: 0.9.99
(collected locally 1.12.2026 — api.github.com is blocked in the cloud; app-report links are admin-only)

הבעיה היא שאוצריא לא מבקשת גישה לקבצים, והיא לא מופיעה בשום מקום להענקת הרשאות.
אני רוצה לתת אבל אוצריא לא מוכנה לקבל...

---
https://otzaria.org/forum/post/48104

<!-- forum-labels: from-forum -->

## Comments
**dudua99** 2026-11-18T12:54:
### בדיקת מקור ההתנהגות ב-Android (`dev`, 4af55735b6)

ב-[`AndroidManifest.xml:2-5`](https://github.com/Otzaria/otzaria/blob/4af55735b6a0a26feb27ce43cc6f6d166415f577/android/app/src/main/AndroidManifest.xml#L2-L5) מוגדרות רק הרשאות `READ_EXTERNAL_STORAGE` ו-`WRITE_EXTERNAL_STORAGE` עם `maxSdkVersion=32`. **לא מוגדרת** `MANAGE_EXTERNAL_STORAGE`, ולכן באפליקציה על Android חדש אין בקשת/הגדרת מערכת של "גישה לכל הקבצים". זה מסביר מדוע לא מופיעה הרשאה כזאת בהגדרות, ואין פירושו בהכרח שבורר התיקיות תקול.

מצד שני, יש בקוד מסלול נפרד לגישה *לתיקייה נבחרת* דרך Storage Access Framework: [`FolderImportChannel.kt:150-159`](https://github.com/Otzaria/otzaria/blob/4af55735b6a0a26feb27ce43cc6f6d166415f577/android/app/src/main/kotlin/org/otzaria/otzaria/FolderImportChannel.kt#L150-L159) משתמש ב-`ACTION_OPEN_DOCUMENT_TREE`, ו-[`android_folder_import_channel.dart:53-60`](https://github.com/Otzaria/otzaria/blob/4af55735b6a0a26feb27ce43cc6f6d166415f577/lib/settings/services/custom_folders/android_folder_import_channel.dart#L53-L60) קורא ל-`pickTree`.

**המלצה:** לברר באיזה מסך/פעולה נדרשת הגישה: לבחירת תיקייה יש לכוון לבורר המובנה במקום לבקש הרשאה גורפת; אם המסלול הספציפי נכשל, לצרף גרסת Android, מסך ונתיב כדי לבדוק את מימוש SAF. אין הצדקה להוסיף הרשאת גישה לכל הקבצים בלי צורך תפקודי מאומת.

**YMP112** 2026-11-26T18:45:
@palmoni5 נדרשת הכרעה: להוסיף `MANAGE_EXTERNAL_STORAGE` (גישה לכל הקבצים באנדרואיד), או להשאיר את בחירת התיקייה הנוכחית דרך SAF? dudua99 המליץ לא להוסיף, וגוגל פליי מגביל את ההרשאה הזאת.

**palmoni5** 2026-11-26T18:49:
מה חוסר ההרשאה גורמת?

**yom-chadash** 2026-11-28T20:31:
### בירור ההקשר המקורי: תוסף Word ושמירת קבצים ב־Android

ב[הודעה המקורית](https://otzaria.org/forum/post/48104) MAKRO מדבר על תוסף Word, ובהמשך [הוא כבר מסר](https://otzaria.org/forum/post/48177) **Samsung Tab A8 עם Android 14**. הדיון הסמוך כולל [דיווח של משתמש אחר על אי־יכולת לשמור קבצים מהתוסף](https://otzaria.org/forum/post/48090). לכן אין צורך לבקש שוב את גרסת Android, והיעדר מתג הרשאה בהגדרות אינו כל האבחון.

**נמצא פער ממשי במסלול הייצוא הנוכחי:**

1. בקוד הציבורי של ״וורד לאוצריא״, manifest ‏1.3.6 בקומיט `528e42ad`, הדף [טוען את `app.js`](https://github.com/YairDaniel11/otzaria-word-plugin/blob/528e42ad393c24aeab283ff9dec30dbf32672758/src/index.html#L994-L995). פונקציית [ייצוא DOCX](https://github.com/YairDaniel11/otzaria-word-plugin/blob/528e42ad393c24aeab283ff9dec30dbf32672758/src/js/app.js#L1675-L1682) יוצרת `Blob`, מייצרת כתובת `blob:`, מפעילה קישור עם `download`, ואז מודיעה ״נשמר״. היא **אינה ממתינה לאישור שמירה מהמארח**. [ייצוא TXT](https://github.com/YairDaniel11/otzaria-word-plugin/blob/528e42ad393c24aeab283ff9dec30dbf32672758/src/js/app.js#L3083-L3089) פועל באותה דרך.
2. באוצריא, [האזנה להורדת WebView מופעלת לפי `isSupported`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/plugin_tab_page.dart#L90-L96), וערך זה הוא [Windows בלבד](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/services/plugin_download_handler.dart#L10-L15). בתלות Android הנעולה, [ה־DownloadListener נרשם רק כאשר האפשרות מופעלת](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_android/android/src/main/java/com/pichillilorenzo/flutter_inappwebview_android/webview/in_app_webview/InAppWebView.java#L331-L332); [המטפל עצמו מעביר אירוע למארח](https://github.com/Otzaria/flutter_inappwebview/blob/d56dcc4ebe62de7d95ac3f5130ce60fbf906828d/flutter_inappwebview_android/android/src/main/java/com/pichillilorenzo/flutter_inappwebview_android/webview/in_app_webview/InAppWebView.java#L1522-L1535), ואינו שומר קובץ בעצמו. במסלול המתואר אין ב־Android חיבור מה־Blob של Word לפעולת שמירה מקומית. בקשת הרשאת אחסון לבדה אינה מוסיפה את החיבור החסר.
3. קיים בגשר מסלול [העלאת בייטים `fs.beginBinaryWrite`](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/bridge/plugin_bridge_adapter.dart#L6205-L6236), אבל Word הנבדק אינו משתמש בו. גם מעבר אליו דורש להשלים ולבדוק את יעד Android: [ה־commit הקיים בוחר נתיב ואז כותב לקובץ](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/bridge/plugin_bridge_adapter.dart#L6300-L6325), ולכן אין להסיק שעצם החלפת הקריאה בתוסף כבר פותרת שמירה אצל ספק מסמכים של Android.

**הטיפול הנכון:** לחבר את ייצוא התוסף לפעולת שמירה של המארח: העברת הבייטים, שם הקובץ והסוג, בחירת מסמך דרך `ACTION_CREATE_DOCUMENT`, וכתיבה דרך ה־URI שהמערכת מחזירה. אפשר להשתמש בתשתית ההעלאה הקיימת, תוך הוספת יעד Android מתאים ושמירת הרשאות התוסף המפורשות. יש להחזיר לתוסף הצלחה/ביטול/שגיאה ורק אז להציג ״נשמר״; אין להעביר כתובת `blob:` למוריד HTTP כאילו הייתה כתובת קובץ ברשת. לפי [חוזה Android ל־SAF](https://developer.android.com/training/data-storage/shared/documents-files), בחירת מסמך בידי המשתמש אינה דורשת הרשאת גישה כללית לקבצים. ה־[manifest הנוכחי](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/android/app/src/main/AndroidManifest.xml#L2-L5) אכן מגביל את הרשאות האחסון הישנות ל־API32; זה מסביר את היעדר המתג ב־Android14, אך אינו מחליף את תיקון מסלול הייצוא.

**תיקון סמוך שכבר קיים:** [PR #4946](https://github.com/Otzaria/otzaria/pull/4946), שהוזכר [בהמשך אותו דיון](https://otzaria.org/forum/post/48178), מוזג ב־17 בנובמבר. הוא מטפל במקרה שבו כשל בקובץ משנה מפיל את כל התוסף עם ״שגיאה בטעינת הקובץ״; ב־HEAD [שגיאה עם `isForMainFrame == false` אינה מפילה את המסך](https://github.com/Otzaria/otzaria/blob/48c441b8c442928c5709eb7502eb42b1da281798/lib/plugins/view/plugin_tab_page.dart#L984-L1010). זה תיקון למסלול טעינה, ולא הוכחה שייצוא Word או הודעת timeout של ZIM תוקנו. צילום ZIM שבדיון שייך למשתמש אחר ומציג שגיאת בדיקת קובץ בתוך תוסף שכבר נטען.

**אימות וגבולות:** נבדקו ההודעות המקוריות, קוד התוסף, הקורא הפעיל, המארח והתלות הנעולה. לא הורץ מכשיר Android ולא זוהה קובץ התוסף שהיה מותקן אצל MAKRO. הפער במסלול הנוכחי מוכח בקוד; שיוכו המדויק לפעולה ההיסטורית עדיין דורש רק **גרסת אוצריא, גרסת התוסף והכפתור שנלחץ** — ייצוא DOCX/TXT, פתיחה או פעולה אחרת — והודעה אם הופיעה. אין כאן סיבה מוכחת לכל תקלות התוספים שבדיון.

**רגרסיה:** ייצוא DOCX ו־TXT מהתוסף המדויק ב־Android14, עם תוכן עברי ובדיקה שהקובץ נפתח מחדש; הצלחה, ביטול ושגיאת ספק מסמכים; יעד מקומי ויעד המחזיר URI; סגירת התוסף בזמן שמירה; והיעדר הודעת הצלחה מוקדמת. יש לשמר גם את התנהגות Windows ואת אי־הפלת התוסף בכשל משאב משני. לא נדרש להוסיף הרשאת ״גישה לכל הקבצים״ כדי לבצע בדיקות אלה.

<!-- otzaria-issue-audit:2026-11-28:4888 -->

