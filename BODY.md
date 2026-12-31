## מה היה שבור
ב-Windows CI הבדיקה `test/navigation/startup_reveal_without_tabs_test.dart` נכשלה מדי פעם ב-`tearDownAll`: המחיקה `dataRoot.delete(recursive: true)` נכשלה עם `errno = 32` (קובץ בתיקייה עדיין פתוח). כך קרה בריצה 52934932365 של PR #8583, שלא נגע בבדיקה, וכך קרה קודם לבדיקה באותו קובץ בשמה הקודם (`startup_reveal_waits_for_library_test`, ב-#5216).

## איזה קובץ היה פתוח, ולמה
בסוף הבדיקות יש בתיקיית הנתונים הזמנית קובץ אחד בלבד: `logs/errors.txt`.
- הבדיקה השנייה ("שגיאת קטלוג אינה פוגעת במסך הריק...") מזריקה שגיאת קטלוג. `LibraryBloc._onLoadLibrary` תופס אותה ורושם אותה דרך `ErrorLogFile.appendInBackground`, שכותב ל-`<dataRoot>/logs/errors.txt` בתוך isolate (`Isolate.run`, ב-Windows זה `CreateFile` עם `FILE_FLAG_WRITE_THROUGH` ובלי `FILE_SHARE_DELETE`).
- ההמשך של הכתיבה (התוצאה מה-isolate) נרשם באזור ה-fake async של `testWidgets`, ורץ רק ב-pump. אחרי סוף הבדיקה אף אחד לא מריץ אותו, ולכן מבחינת הבדיקה הכתיבה לא מסתיימת לעולם. גם `tester.runAsync(ErrorLogFile.flushPending)` לא עוזר: הוא ממתין עד ה-timeout וחוזר.
- כלומר אף אחד לא חיכה לכתיבה הזו לפני המחיקה. כתיבות write-through ב-Windows CI איטיות לפעמים פי 10 (ב-#5216 תועדו 210 כתיבות שלקחו 34 שניות במקום 3.4). כשהכתיבה עוד רצה, הקובץ פתוח והמחיקה נכשלת ב-errno 32.

הוכחה דטרמיניסטית ב-dev: `ErrorLogFile.flushPending(timeout: 10s)` ב-`tearDownAll` ממתין תמיד 10 שניות מלאות (3 מתוך 3 ריצות), כי הכתיבה של הבדיקה השנייה לעולם לא מדווחת כגמורה.

## התיקון (בבדיקות בלבד)
- `test/test_helpers/error_log_flush.dart` — `flushErrorLog(tester)`: מחליף זמן אמת קצר (`runAsync`) ו-`pump` עד ש-`ErrorLogFile.flushPending` מסתיים. ה-isolate סוגר את הקובץ לפני שהוא מחזיר תשובה, ולכן כשהפונקציה חוזרת הקובץ סגור.
- הבדיקה השנייה קוראת ל-`flushErrorLog` אחרי השגיאה שהיא עצמה הזריקה.
- `tearDownAll` בודק לפני המחיקה שאין כתיבת לוג תלויה (אם יש, הבדיקה נכשלת עם הסבר, ולא מחכה ומסתירה את זה).

אין לולאת retry ואין try/catch: מי שהחזיק את הקובץ הוא הקוד שלנו, והבדיקה מחכה לו עכשיו.

## בדיקות דומות
הרצתי עם מונה מקומי (לא נכלל בשינוי) ב-`ErrorLogFile` את כל 89 קובצי הבדיקה שמשתמשים בתיקיית נתונים זמנית (`debugOverrideDataRootPath`) ו-`testWidgets`: רק הבדיקה הזו השאירה כתיבת לוג שלא הסתיימה. בכל השאר הכתיבות הסתיימו.

Refs #5216

## בדיקות
- הבדיקה החדשה ב-`tearDownAll` נכשלת על dev (`Actual: 0:00:10.002362`) ועוברת בענף (כל הקובץ: 2 שניות במקום 12).
- `flutter test -j 1 test/navigation/`: בענף 839 עברו, 1 נכשל; ב-dev 839 עברו, 1 נכשל. הכישלון זהה בשניהם ולא קשור (`navigation_repository_test`: "מסד שאינו קריא נחשב ספרייה ריקה" — הסביבה רצה כ-root, ולכן המסד קריא).
- Windows (windows-latest בפורק, 30 עותקים של הקובץ ב-`-j 4` כמו ב-job של Windows): בענף 120/120 עברו. ב-dev 120/120 עברו גם כן: הכשל לא שוחזר ב-30 ריצות. הוא נדיר, ותלוי באיטיות הדיסק של ה-runner.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות.
- בדיקה עצמאית של מי מחזיק קובץ פתוח: האטה מקומית של 3 שניות בכתיבה ב-isolate (לפני `fsync`, כשהקובץ פתוח; לא חלק מהשינוי), ובתחילת `tearDownAll` רשימה של `/proc/self/fd` שמצביעים לתיקיית הנתונים. ב-dev: `logs/errors.txt` עדיין פתוח ברגע המחיקה. בענף: אין אף קובץ פתוח. בלי ההאטה אין קובץ פתוח בשני הצדדים (במכונה מהירה), ולכן ב-Windows הכשל נדיר.
- סריקה של כל 259 קובצי הבדיקה שמשנים את תיקיית הנתונים (`debugOverrideDataRootPath`), עם בדיקה מקומית בסוף כל קובץ אם נשארה כתיבת לוג ברקע. מלבד הקובץ הזה נמצאו שניים, `pdf_indexing_document_test.dart` ו-`empty_toc_left_pane_test.dart`. בשניהם הכתיבה הולכת לתיקיית הנתונים הכללית של הבדיקות, שהמחיקה שלה ב-`flutter_test_config.dart` כבר סובלנית לקובץ פתוח. אף אחד מהם לא כותב לתיקייה שהוא עצמו מוחק.

<!-- SUITE -->
