## מה המשתמש עושה
פותח את אוצריא בלינוקס מהחבילה המלאה (otzaria-linux-full) או מבנייה עצמית — כל התקנה שאין בה `otzaria.desktop` של המערכת. שתי שניות אחרי שהחלון מוצג, `PluginProtocolRegistrationService.ensureRegistered` רושם את `otzaria://` ואת קובצי `.otzplugin`.

## סיבת השורש
ב-`_ensureLinuxRegistration`, בכל הפעלה:
- `otzaria.desktop` נכתב מחדש עם `flush: true`, גם כשהתוכן זהה.
- `update-desktop-database` רץ, ואחריו `xdg-mime default` פעמיים. כל פקודה כזו היא שתי הרצות תהליך (`which` ואז הפקודה), שתיהן דרך shell — שש הרצות תהליך בסך הכול.

קובץ ה-MIME שלידו כבר נכתב רק כשהוא השתנה (38b707bfb), וכך גם הרג'יסטרי ב-Windows (b2f8d33cc). קובץ ה-desktop לא קיבל את אותו טיפול.

## התיקון
- `otzaria.desktop` נכתב דרך `writeIfChanged`, הפונקציה הקיימת.
- `update-desktop-database` רץ רק כשהקובץ השתנה, נמחק, או כש-`mimeinfo.cache` (שהפקודה מייצרת) חסר או לא כולל את `otzaria.desktop` — כך ריצה שנקטעה או נכשלה מתוקנת בהפעלה הבאה, גם כשהמטמון של אפליקציות אחרות כבר קיים.
- `xdg-mime default` רץ רק כשהקובץ השתנה, או כש-`mimeapps.list` של המשתמש (`$XDG_CONFIG_HOME`, ואם הוא לא מוגדר `~/.config`) עדיין לא קובע את `otzaria.desktop` כברירת המחדל הראשונה לשני הסוגים. אם הקובץ חסר, במיקום אחר או לא ניתן לקריאה, `xdg-mime` רץ כמו קודם. כך רישום שנמחק או שונה חוזר בהפעלה הבאה, בדיוק כמו היום.
- כדי שאפשר יהיה לבדוק את הנתיב הזה: הבנאי מקבל סביבה ומריץ פקודות (`@visibleForTesting`). ברירת המחדל זהה למה שהיה (`Process.run(..., runInShell: true)`).

הקובץ של המשתמש (#2777), חבילות deb/rpm, Windows ומצב נייד — אין שינוי.

## לפני / אחרי
`ensureRegistered()` האמיתי, ‏HOME זמני, הכלים האמיתיים (desktop-file-utils, xdg-utils). "קבוע" = כל הפעלה אחרי הראשונה, ממוצע של 10 קריאות. JIT, ‏`flutter test`. "חלש" = ליבה אחת (`taskset -c 0`).

| | dev רגיל | ענף רגיל | dev חלש | ענף חלש |
|---|---|---|---|---|
| זמן קיר להפעלה | 92-101 ms | 6-7 ms | 90-93 ms | 7-9 ms |
| CPU של האפליקציה | 51-55 ms | 8-10 ms | 41-43 ms | 7 ms |
| CPU של תהליכי בן | 47-49 ms | 0 | 38-39 ms | 0 |
| הרצות תהליך | 6 | 0 | 6 | 0 |
| כתיבות של otzaria.desktop | 1 (fsync) | 0 | 1 | 0 |

ההפעלה הראשונה (רישום מלא) זהה בשני הצדדים, כ-125-230 ms.

בדיקה חוזרת עם הכלים האמיתיים (HOME זמני): הפעלה ראשונה 8 תהליכים; הפעלה שנייה ושלישית 0 תהליכים (5-15 ms). אחרי `xdg-mime default other.desktop x-scheme-handler/otzaria` ההפעלה הבאה מריצה שוב את `xdg-mime` ו-`xdg-mime query default x-scheme-handler/otzaria` מחזיר `otzaria.desktop`, כמו ב-dev. מחיקת `mimeinfo.cache` או `mimeapps.list` — רק הכלי המתאים רץ שוב.

שורות ב-lib: ‏+88 / -8. רוב התוספת היא `isDefaultLinuxHandlerIn` והתיעוד שלה. אין הגדרה חדשה ואין שינוי בממשק.

## בדיקות
- חדשה: `test/plugins/services/plugin_protocol_linux_launch_cost_test.dart` (Linux בלבד, מריץ פקודות מזויף שמשאיר על הדיסק את מה שהכלים האמיתיים משאירים):
  - הפעלה ראשונה רושמת הכול.
  - הפעלה חוזרת בלי שינוי: 0 פקודות, הקובץ לא נכתב. ב-dev: ‏6 פקודות.
  - `mimeapps.list` שנמחק: רק `xdg-mime` רץ שוב, ו-`otzaria.desktop` לא נכתב.
  - קובץ של גרסה קודמת (שם עברי בלבד) נכתב מחדש ונרשם מחדש.
  - `mimeinfo.cache` של אפליקציות אחרות בלי `otzaria.desktop`: ‏`update-desktop-database` רץ שוב.
  - בדיקת יחידה של `isDefaultLinuxHandlerIn`.
- על dev עם ממשק הבדיקה בלבד (941d7d0fa) נכשלות 2 מתוך 4; בלי התיקון האחרון נכשלת גם בדיקת `mimeinfo.cache`.
- הבדיקה החדשה, `plugin_protocol_registration_service_test` ו-`installer_scripts_test`: ענף 274 עברו, 1 דולגה; dev (בלי הקובץ החדש) 268 עברו, 1 דולגה.
- `dart analyze` ו-`dart format` נקיים. `ui_lint --check`: אין הפרות חדשות.

<!-- SUITE -->

## מה עוד נמצא בתחום התוספים
- אירועי הלוח של תוספים (`getPublishedRecordsFull('calendar.event')`): ‏`Isolate.run` עם חיבור SQLite חדש בכל החלפת ספר, גם כשאין שום תוסף — 1.3 ms קיר לקריאה, מתחת לסף, ולכן לא תוקן.
- ב-Windows וב-Android: חימום WebView בכל הפעלה כשיש תוסף מופעל. לא נמדד בענן.
- אחרי כל עדכון תוכנה: חילוץ מלא של שלושת ארכיוני התוספים המצורפים לפני בדיקת הגרסה. לא נמדד (otzaria.org חסום בענן).
