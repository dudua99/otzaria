## מה היה שבור

תוסף שקורא ל־`app.openUrl` עם כתובת שאינה ברשימת ההיתר שלו מקבל מהאפליקציה דיאלוג "פתיחת קישור חיצוני". הקריאה ממתינה לתשובת המשתמש, אבל היא לא הייתה ברשימת הקריאות שמוחרגות מתקרת ה־RPC הכללית של 30 שניות (`PluginBridgeHandler.hasOwnTimeout`).

לכן אחרי 30 שניות הגשר החזיר לתוסף `error.timeout` בזמן שהדיאלוג עוד פתוח. התוסף הציג את הודעת הכישלון שלו ("לא ניתן לפתוח כעת את הקישור, הכתובת הועתקה") לצד דיאלוג האישור, כלומר שתי הודעות סותרות. ואם המשתמש אישר אחר כך, הקישור נפתח בכל זאת, אחרי שהתוסף כבר דיווח שנכשל.

`shortcut.create` שבור באותה צורה: גם הוא מציג דיאלוג אישור וממתין לו בלי החרגה.

## שורש

739bf11a4 ("תוספים: app.openUrl פותח בלי אישור רק יעד שהתוסף רשאי לפנות אליו ברשת") הוסיף ל־`app.openUrl` דיאלוג אישור, ולא החריג את הקריאה מה־timeout הגנרי. `shortcut.create` הציג דיאלוג כזה מלכתחילה. `ui.showConfirm` ושאר הקריאות שממתינות לדיאלוג כבר מוחרגות.

## התיקון

`app.openUrl` ו־`shortcut.create` נוספו ל־`hasOwnTimeout`, ליד `ui.showConfirm`. החלטת המשתמש אינה מוגבלת בזמן, והתוסף מקבל תשובה אחת בלבד: `true` כשהקישור נפתח ו־`false` כשהמשתמש סירב. התיעוד (`docs/plugin-sdk/README.md`, `API_REFERENCE.md`) עודכן בהתאם.

הודעת ה"הועתקה" עצמה אינה מקוד האפליקציה, היא מגיעה מקוד התוסף. התיקון מסיר את המצב שבו האפליקציה דיווחה לתוסף על כישלון בזמן שהדיאלוג עוד פתוח.

Fixes #8276

## בדיקות

- בדיקה חדשה ב־`test/plugins/bridge/plugin_bridge_handler_test.dart`: `app.openUrl` ו־`shortcut.create` ממתינות 31 שניות לאישור ומחזירות את תשובת המשתמש. על dev שתיהן נכשלות (מתקבלת תשובת `error.timeout` לפני ההחלטה), ועל הענף הן עוברות.
- `flutter test -j 1 test/plugins/bridge/ test/plugins/plugin_method_versions_test.dart test/plugins/plugin_api_reference_format_test.dart test/plugins/design_guide/design_guide_snippets_test.dart`:
  - ענף: 1147 עברו, 1 דולגה, 1 נכשלה
  - dev: 1145 עברו, 1 דולגה, 1 נכשלה
  - הכישלון זהה בשניהם ("כשל באמצע הכתיבה אינו פוגע בקובץ הקיים" ב־`plugin_bridge_adapter_test.dart`). הוא קיים כבר על dev ואינו קשור לשינוי.
- `dart analyze` ו־`dart format` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->
