## מה היה שבור
במצב לא מקוון, כשהחיפוש החכם כבר מותקן בפורמט keyed של המנוע, ומסייע ההורדה או המתקין הניחו בתיקיית `semantic-import` סט מוכן לגרסת ספרייה חדשה יותר, בכרטיס החיפוש החכם בהגדרות לא הופיע כפתור ההתקנה. ההתקנה עצמה עובדת בלי רשת, אבל לא הייתה דרך להפעיל אותה.

## הסיבה
fbd06500e (‏#8239) הציג את הכפתור בשלב `ready` רק כש-`canDownload` (‏`!offline || stagedDataFound`). בשלב `ready` הדגל `stagedDataFound` בא מ-`_hasStagedUpdate()`, שבודק רק את הפורמט הישן (`_staged`, ‏OXV). בשלב `needsDownload` שלידו כבר נבדקת התיקייה המוכנה של פורמט keyed (`_preparedMirror`). לפני #8239 הכפתור הוצג בשלב `ready` תמיד, ולכן זו רגרסיה.

## התיקון
ב-`_hasStagedUpdate()` (קובץ אחד, ‎+5 שורות): כשהסט בפורמט keyed, הפונקציה בודקת את התיקייה המוכנה כמו בשלב `needsDownload`, ורק כשגרסת הספרייה שונה מהגרסה המותקנת. התנאי על הגרסה הכרחי: `_performKeyedJob` מוחק סט מוכן של הגרסה שכבר מותקנת ואינו מתקין אותו, ובלי התנאי היה מוצג "התקן" שלא עושה כלום.

Refs #8239 (תיקון רגרסיה של PR שמוזג)

## בדיקות
- בדיקה חדשה ב-`test/semantic_search/semantic_keyed_update_test.dart`: ‏"offline, data prepared for a newer library is offered to install". על dev היא נכשלת (`stagedDataFound` ‏false), עם התיקון עוברת, והכפתור מתקין מהתיקייה המוכנה (`fromDrive`).
- `semantic_keyed_update_test` + `semantic_data_panel_offline_test` + `semantic_staged_import_test`: ‏‎+102, הכול עובר.
- כל 155 קובצי הבדיקה שמזכירים semantic, ‏`flutter test -j 1`: בענף ‎+3838 ~79 -5, ב-dev ‏‎+3837 ~79 -5. חמשת הכישלונות זהים בשניהם (תיקייה מוגנת מכתיבה ומחיקה שנכשלה, שאינן מתקיימות בהרצה כ-root בסביבת הבדיקה).
- `dart analyze` ו-`dart format` נקיים, ‏ui_lint בלי הפרות חדשות.

<!-- SUITE -->
