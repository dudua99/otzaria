## מה היה שבור

תוסף שקורא ל־`app.openUrl` עם כתובת שאינה ברשימת ההיתר שלו מקבל מהאפליקציה דיאלוג "פתיחת קישור חיצוני". הקריאה ממתינה לתשובת המשתמש, אבל היא לא הייתה ברשימת הקריאות שמוחרגות מתקרת ה־RPC הכללית של 30 שניות (`PluginBridgeHandler.hasOwnTimeout`).

לכן אחרי 30 שניות הגשר החזיר לתוסף `error.timeout` בזמן שהדיאלוג עוד פתוח. התוסף הציג את הודעת הכישלון שלו ("לא ניתן לפתוח כעת את הקישור, הכתובת הועתקה") לצד דיאלוג האישור, כלומר שתי הודעות סותרות. ואם המשתמש אישר אחר כך, הקישור נפתח בכל זאת, אחרי שהתוסף כבר דיווח שנכשל.

`shortcut.create` שבור באותה צורה: גם הוא מציג דיאלוג אישור וממתין לו בלי החרגה. כך גם `ui.showWarning`, `ui.pickFolder`, `fs.pickUserFile` ו-`reader.closeTab` כשיש בכרטיסייה שינויים שלא נשמרו. כולן ממתינות לדיאלוג אישור או לדיאלוג של המערכת. התאומים שלהן, `ui.showConfirm` ו-`fs.pickUserFolder`, כבר היו מוחרגים.

## שורש

739bf11a4 ("תוספים: app.openUrl פותח בלי אישור רק יעד שהתוסף רשאי לפנות אליו ברשת") הוסיף ל־`app.openUrl` דיאלוג אישור, ולא החריג את הקריאה מה־timeout הגנרי. `shortcut.create` הציג דיאלוג כזה מלכתחילה. `ui.showConfirm` ו-`fs.pickUserFolder` כבר היו מוחרגים, אבל לא כל הקריאות שממתינות לדיאלוג.

## התיקון

`app.openUrl`, `shortcut.create`, `ui.showWarning`, `ui.pickFolder`, `fs.pickUserFile` ו-`reader.closeTab` נוספו ל־`hasOwnTimeout`, ליד `ui.showConfirm` ו-`fs.pickUserFolder`. החלטת המשתמש אינה מוגבלת בזמן, והתוסף מקבל תשובה אחת בלבד: `true` כשהקישור נפתח ו־`false` כשהמשתמש סירב. התיעוד (`docs/plugin-sdk/README.md`, `API_REFERENCE.md`) עודכן בהתאם.

הודעת ה"הועתקה" עצמה אינה מקוד האפליקציה, היא מגיעה מקוד התוסף. התיקון מסיר את המצב שבו האפליקציה דיווחה לתוסף על כישלון בזמן שהדיאלוג עוד פתוח.

Fixes #8276

## בדיקות

- בדיקה חדשה ב־`test/plugins/bridge/plugin_bridge_handler_test.dart`: כל אחת מ-6 הפעולות ממתינה 31 שניות להחלטה ומחזירה את תשובת המשתמש. על dev כל 6 המקרים נכשלים (מתקבלת תשובת `error.timeout` לפני ההחלטה), ועל הענף כולם עוברים.
- `flutter test -j 1 test/plugins/bridge/ test/plugins/plugin_method_versions_test.dart test/plugins/plugin_api_reference_format_test.dart test/plugins/design_guide/design_guide_snippets_test.dart`:
  - ענף: 1151 עברו, 1 דולגה, 1 נכשלה.
  - dev עם קובץ הבדיקה החדש: 1145 עברו, 1 דולגה, 7 נכשלו. 6 מהן הן הבדיקות החדשות.
  - הכישלון שנשאר זהה בשניהם ("כשל באמצע הכתיבה אינו פוגע בקובץ הקיים" ב־`plugin_bridge_adapter_test.dart`). הוא בודק כשל הרשאות, וההרצה הייתה כ-root, שמתעלם מהרשאות. הוא נכשל גם על dev ואינו קשור לשינוי.
- `dart analyze` ו־`dart format` על הקבצים שהשתנו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.

<!-- SUITE -->
