<!-- NOT READY — אין PR. ראו VERDICT.md. -->
## סיכום הבדיקה (#7397)

חנות התוספים (`otzaria.plugins_directory` 2.14.1) נשארה לבנה בזמן עדכון הספרייה ואיחוד האינדקס, ונפתחה מיד כשהאיחוד הסתיים.

נבדק כל מה שהחנות קוראת לו בזמן העלייה. קוד החנות לקוח מ-Otzaria/otzaria-plugins-store, אותה גרסה כמו אצל המדווח. נבדק גם כל מה שהמארח עושה ב-`onLoadStop`. אף אחד מהם לא נוגע במסד הספרייה, בשער ההחלפה שלה (`LibraryAccessGate`), ב-`DbReadWorker` או במנוע החיפוש:

| קריאה | מטפל במארח | תלוי בספרייה/באינדקס? |
|---|---|---|
| `app.getInfo` | `PackageInfo` | לא |
| `app.getTheme`, `app.getLocale` | הגדרות בזיכרון | לא |
| `storage.get` / `storage.set` | `PluginRegistryRepository` (מסד התוספים, קובץ נפרד) | לא |
| `plugin.listInstalled` | `getAllPlugins` (מסד התוספים) | לא |
| `network.fetchStream` (otzaria.org) | `PluginNetworkFetchService`, ‏`http.Client` משלו | לא |
| `onLoadStop` | גופנים (`Isolate.run`), הרשאות (מסד התוספים), סקריפט boot | לא |

`LibraryAccessGate` סוגר את המסד רק לזמן ההחלפה עצמה. השער של סוף האינדוקס (`StartupWorkGate`) דוחה רק את סנכרון הרקע של הקבצים.

לכן לא נמצא בקוד דבר שמחכה לאיחוד. הסימפטום אפשרי רק בצד WebView2 (Windows), ולא ניתן לשחזר אותו כאן. הבדיקה המקומית ב-Windows מתוארת ב-VERDICT.md.

Refs #7397
