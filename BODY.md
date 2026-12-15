## מה השתנה

ארבעה קבצים תחת `test/plugins/bridge/`: בדיקה אחת אוחדה לבדיקה מקבילה (נשארה כפולה אחת פחות), ארבע בדיקות/הצהרות חוזקו. בלי שינוי ב-`lib/`. שני קומיטי "פורמט" נפרדים (ל-dev שני הקבצים לא מפורמטים). נקראו במלואם כל 31 קובצי התיקייה.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה כיום מיותרת / לא בודקת | בדיקה מקבילה | פעולה (+ מוטציה) |
|---|---|---|---|---|---|---|
| 1 | 539f45513 | `plugin_bridge_remote_file_test.dart:289` — url חסר או לא תקין | `_requireAllowedNetworkUri` (`plugin_bridge_adapter.dart:9646`) — כל `network.fetchFile` | שם הבדיקה מבטיח "לא תקין" אך הקלט היחיד הוא `{}` — ענף ה-URL שאינו ניתן לפענוח לא נבדק | אין | נוסף קלט `http://[`. מוטציה: הענף "invalid URL" זורק `error.forbidden` — הישנה עוברת, החדשה נכשלת |
| 2 | 6b1dce36f | `plugin_bridge_ui_message_tap_test.dart:240` — tapEvent עם תווים לא חוקיים נדחה | בדיקת התבנית של `tapEvent` ב-`ui.showMessage` (`plugin_bridge_adapter.dart:5793`) | `throwsException` — כל חריגה, גם שגיאת הקמה, מספקת | אין | נבדק `error.invalid_params` ושלא נשלח אירוע. מוטציה: ההודעה → `'x'` — הישנה עוברת, החדשה נכשלת |
| 3 | bf3ddcf0d | `plugin_extract_zstd_test.dart:230` — כל אפשרויות החילוץ עוברות לשירות בלי הרשאת רשת | `fs.extractZstd` | `expect(plugin.manifest.networkEnabled, isFalse)` בודקת רק את ערך ה-fixture שהבדיקה עצמה בנתה (שורה 139) | אין | ההצהרה הוסרה; שאר הבדיקה (`fs.received == args`) נשארת |
| 4 | eb50cf2a5 | `plugin_bridge_ui_print_test.dart:503` — ui.print בלי ארגומנטי עימוד — ברירות המחדל של המנוע | `ui.print` — `plugin_bridge_adapter.dart:5703`, `_parsePdfLayout` | אותה קריאה בדיוק (`execute('ui','print',{})`) כמו הבדיקה בשורה 199 ורק מוסיפה `layout == null` | `plugin_bridge_ui_print_test.dart:199` — ui.print מדפיס את המופע הקורא | אוחדה: ההצהרה `layout isNull` הועברה לבדיקה בשורה 199 והכפולה הוסרה. מוכחה: `_parsePdfLayout` מחזיר layout גם בלי ארגומנטים — הבדיקה המאוחדת נכשלת |

## ממצא נוסף (לא שונה ב-PR הזה)

`network.fetchFile` עם `url` שאינו מחרוזת (למשל `{'url': 5}`) זורק `TypeError` מהמרת הטיפוס בשורה 9646 ב-`plugin_bridge_adapter.dart` ולא `error.invalid_params` כמו שאר הקלטים הלא תקינים. הבדיקה אינה כוללת קלט כזה כדי לא לקבע את ההתנהגות; ייתכן שכדאי לתקן בנפרד ב-`lib/`.

## בדיקות

- `flutter test test/plugins/bridge/` על בסיס הענף (04dd3bb51): 1100 עברו, 1 דולגה, 1 נכשלה; בענף: 1099 עברו, 1 דולגה, 1 נכשלה. ההפרש — הבדיקה שאוחדה. (על `dev` העדכני 1101 — `dev` הוסיף בינתיים בדיקה ב-`plugin_bridge_reader_print_range_test.dart`, שהענף לא נוגע בו.) הכישלון הקיים בשני הצדדים (`כשל באמצע הכתיבה אינו פוגע בקובץ הקיים`) נובע מהרצה כ-root ואינו קשור.
- מוטציות (בסיס מול ענף): הענף "invalid URL" זורק `error.forbidden` — בסיס 35/0, ענף 34 עברו / 1 נכשלה; הודעת tapEvent → `'x'` — בסיס 6/0, ענף 5 / 1; `_parsePdfLayout` מחזיר layout גם בלי ארגומנטים — 2 נכשלות בשני הצדדים (בענף: הבדיקה המאוחדת ו-"בלי ארגומנטי עימוד לא נבנה layout").
- כיסוי (`--coverage` על `plugin_bridge_ui_print_test.dart`, בענף ובבסיס): 0 שורות ב-`lib/` שכוסו בבסיס ואינן מכוסות בענף.
- `dart analyze` נקי; `dart format --set-exit-if-changed` על כל הקבצים בראש הענף: נקי.

<!-- SUITE -->
