## מה היה שבור

אצל המדווח של #7339 חלק מהתוספים נפתחו כדף לבן לגמרי. לא הופיעה הודעה, ובאוצריא "הכל נראה רגיל". הסרה והתקנה מחדש דרך "חנות התוספים" פתרו את זה. בדוח של המדווח אין שום שורה שקשורה לתוספים, וגם בדוחות אחרים אין `plugin_logs` ואין פלט console של התוספים. לכן אי אפשר היה לדעת מהדוח מה נשבר.

בקוד יש מסלול אחד שמייצר בדיוק "דף לבן בלי עקבות": כשקובץ הכניסה של תוסף מותקן (למשל `index.html` בתוך תיקיית `.release-<hash>`) חסר בדיסק, `PluginTabPage` מחזיר `SizedBox.shrink()` עם ההערה "התוסף כבר הוסר — הטאב ייסגר בקרוב". אלא שתוסף שעדיין מותקן, ושתיקיית ה-release שלו חסרה או חלקית, נשאר ככה לתמיד. לא מוצגת הודעה ולא נכתבת שורה ל-errors.txt. גם מופע רקע (`PluginBackgroundHost`) עם קובץ כניסה חסר לא עולה, בלי שום רישום.

## הסיבה

- `SizedBox.shrink` לקובץ כניסה חסר נכנס ב-c2feaaf2d ("מערכת התוספים: תיעוד למפתחים, ותיקונים"), בהנחה שקובץ חסר קורה רק כשהתוסף הוסר.
- ‏3cc417e2d (‏#3380) העביר את בדיקת הקובץ לאסינכרונית ושמר על אותה התנהגות.

## מה נבדק במסלול העדכון (סעיף 1 בבקשה)

ההשערה הייתה שעדכון שהכתיבה שלו נכשלת באמצע משאיר תוסף רשום עם release שבור. אצל המדווח תיקיית הנתונים נמצאת בכונן D: נייד, ויש שגיאות Win32 1006 ו-`disk I/O error` חוזרות. בדקתי את זה בקוד ובבדיקה:

- החילוץ (`extractPluginArchive`) משווה את גודל כל קובץ לגודל שבחבילה, ונכשל אם הם שונים.
- `_finalizeInstall` מעתיק לתיקיית `.release-` חדשה. רק אחרי העתקה מלאה הוא רושם את `install_path` ב-DB, באותה טרנזקציה עם ההרשאות. בכל כשל לפני ה-commit התיקייה החדשה נמחקת והגרסה הקודמת נשארת פעילה.
- בדיקה חדשה מזריקה כשל I/O באמצע ההעתקה (Win32 1006) בעדכון ובהתקנה חדשה. היא עוברת גם על dev: לא נרשם release חלקי, הגרסה הישנה נשארת, והשגיאה נזרקת לקורא.

**מסקנה:** מסלול ההתקנה של אוצריא לא משאיר release חלקי, ולכן לא תיקנתי בו כלום. מה שגרם לחוסר אצל המדווח לא הוכח. אפשרויות: כותב חיצוני, כונן שהתנתק אחרי ההתקנה, או סיבה אחרת לגמרי שבה הקובץ קיים והדף ריק, כמו מודול שנחסם מ-`file://`. לכן זה **Refs** ולא Closes.

## התיקון

- **טאב תוסף:** כשקובץ הכניסה חסר מוצגת עכשיו הודעה במקום דף לבן: "קובץ הפתיחה של התוסף חסר". מתחת לה מופיע הנתיב. בתוסף שאינו בפיתוח נוספת השורה "אפשר להסיר את התוסף ולהתקין אותו מחדש". ההודעה משתמשת ב-`OtzariaErrorState` הקיים, בלי רכיב חדש ובלי הגדרה חדשה. כל עוד הבדיקה האסינכרונית לא הסתיימה, נשאר `SizedBox.shrink` כמו קודם.
- **errors.txt** (נכלל בכל דוח): פונקציה חדשה, `logPluginEntrypointMissing`, כותבת סעיף אחד בשם `Plugin entrypoint missing`. הסעיף כולל: Plugin, Version, Source, StorageOrigin (legacyFile/isolated), InstallPath, ReleaseDir, InstallDirExists, UpdatedAt. היא נקראת מהטאב וממופע הרקע, רק לתוסף שאינו בפיתוח, כדי לא להציף מפתחים. כך הדוח הבא יגיד מעצמו אם החסר הוא הקובץ, כל תיקיית ה-release, או אף אחד מהם.
- לא בוצעה העברה של legacyFile ל-isolated (הצעה ב), כי שום בדיקה לא הראתה שהיא הסיבה.

## להחלטת המתחזקים

- אם הדוח הבא יראה `InstallDirExists: true` בלי סעיף `Plugin entrypoint missing`, הדף הריק נובע מתוכן הדף ולא מקובץ חסר. במקרה כזה השלב הבא הוא רישום שגיאות ה-console של הדף ל-errors.txt. זה לא נעשה כאן, כי אין היום נקודה בקוד שמזהה "דף שנטען ונשאר ריק".
- כשהקובץ קיים אבל טעינת המסמך נכשלת (`Entrypoint load failed`), כבר מוצג מסך שגיאה. השגיאה נרשמת רק ל-`plugin_logs`, שלא נכלל בדוחות. אפשר להוסיף גם שם את אותו סעיף ל-errors.txt.

Refs #7339
Refs #7427


## צילומים מהאפליקציה

צילומים מהאפליקציה האמיתית: build של Linux (debug, Flutter 3.50.1) על Xvfb, חלון 1280×800, ממשק בעברית, ספרייה v41. התוסף "תוסף לדוגמה" נארז ל-`.otzplugin` והותקן במסלול ההתקנה הרגיל של האפליקציה (דיאלוג "התקנת תוסף" → "התקן"), כלומר תוסף מותקן ולא תוסף פיתוח. אחרי שהטאב שלו נפתח כרגיל, נמחק `index.html` מתיקיית ה-`.release-…` שלו והטאב נפתח מחדש.

**0. התוסף נפתח כרגיל (לפני המחיקה), זהה בשני ה-builds:**

![התוסף נפתח כרגיל](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/after_ok_light.png)

**לפני (dev ‏1b20b6096) ואחרי (הענף), אחרי מחיקת `index.html` — בהירה:**

![לפני משמאל, אחרי מימין — בהירה](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/missing_before_left_after_right_light.png)

**כהה:**

![לפני משמאל, אחרי מימין — כהה](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/missing_before_left_after_right_dark.png)

מסך מלא: [לפני בהירה](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/before_missing_light.png) · [אחרי בהירה](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/after_missing_light.png) · [לפני כהה](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/before_missing_dark.png) · [אחרי כהה](https://raw.githubusercontent.com/dudua99/otzaria/a792943ffc5e4f5ddbdac7942e2a035cef47af53/after_missing_dark.png)

- לפני: אזור התוכן ריק לגמרי (אין WebView ואין שום טקסט; ההודעה בפינה היא הודעת האינדוקס של ההפעלה הראשונה בסביבת הצילום).
- אחרי: "קובץ הפתיחה של התוסף חסר", מתחתיה הנתיב המלא של `index.html`, והשורה "אפשר להסיר את התוסף ולהתקין אותו מחדש."

הסעיף שנכתב ל-errors.txt באותה פתיחה (הנתיבים מקוצרים):

```
=== Plugin entrypoint missing 2026-12-15T21:45:33.047182 ===
Version: 0.9.98+99803
Exception: Entrypoint file not found: <data>/plugins/installed/local.shots.entry/.release-LEIHMW/index.html
Plugin: local.shots.entry
Version: 1.0.0
Source: packaged
StorageOrigin: isolated
InstallPath: <data>/plugins/installed/local.shots.entry/.release-LEIHMW
ReleaseDir: .release-LEIHMW
InstallDirExists: true
UpdatedAt: 2026-12-15T21:38:21.558785
```

(ב-build של debug הפונקציה מדפיסה לקונסול במקום לכתוב לקובץ, כמתוכנן. לכן הסעיף הזה נלקח מהרצה נוספת של אותו תרחיש עם הדגל לבדיקות `debugForcePluginWebViewFailureFileLog = true`, שמפעיל את מסלול הכתיבה של release. ב-dev לא נרשם דבר.)

## בדיקות

- בדיקות חדשות שנכשלות על dev ועוברות על הענף:
  - `plugin_tab_page_entrypoint_test`: "קובץ כניסה חסר בתוסף מותקן מציג הודעה ונרשם ללוג (#7339)". על dev נמצאו 0 ווידג'טים עם הטקסט.
  - `plugin_webview_failure_log_test`: "קובץ כניסה חסר נרשם עם פרטי ההתקנה (#7339)". הסעיף נכתב ל-errors.txt אמיתי בתיקייה זמנית. על dev הבדיקה לא מתקמפלת, כי הפונקציה לא קיימת.
  - `plugin_background_host_test` (‏#3380, מופע רקע): נוספה בדיקה ששני הקבצים החסרים נרשמים. על dev נמצאו 0 רישומים.
- בדיקה שעוברת גם על dev, ונשארת כהגנה מפני רגרסיה: `plugin_installer_service_test`, "כשל כתיבה באמצע ההעתקה אינו רושם release חלקי", בשני מקרים: עדכון והתקנה.
- `flutter test -j 1` (Flutter 3.50.1) על 28 הקבצים שמייבאים את `plugin_tab_page.dart`, `plugin_webview_failure_log.dart`, `plugin_installer_service.dart` או `plugin_background_host.dart`, ועל `tool_tab_reload_stability_test` ו-`plugin_webview_multiview_test`:
  - ענף: 311 עברו, 5 דולגו, 0 נכשלו
  - בסיס (upstream/dev 1b20b6096, עם קבצי הבדיקה של הענף): 304 עברו, 5 דולגו, 3 נכשלו. שלוש הבדיקות שנכשלות הן בדיוק שלוש הבדיקות החדשות (`plugin_webview_failure_log_test` לא מתקמפל על dev, ולכן גם שאר הבדיקות בקובץ הזה לא רצות שם).
- `flutter analyze` על כל הפרויקט: אין בעיות. `dart format --set-exit-if-changed` על 7 הקבצים שנגעתי בהם: נקי. ‏`test/plugins/view/plugin_background_host_test.dart` לא היה מפורמט ב-dev, ולכן הפורמט נמצא בקומיט נפרד. `dart tool/ui_lint_cli.dart`: הפלט זהה לבסיס.
- קונפליקטים: הענף מתמזג נקי עם dev. אין קונפליקט חדש מול 121 ה-PR הפתוחים.
- PR-ים חופפים, כולם מתמזגים נקי עם הענף:
  - #7405 (`plugin_tab_page.dart` וקובץ הבדיקה שלו)
  - #7456 (`plugin_tab_page_entrypoint_test.dart`)
  - #7462 (`plugin_installer_service_test.dart`)

<!-- SUITE -->
