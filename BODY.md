## מה היה שבור
ב-#3512 נשאר סעיף אחד שאפשר לסגור בלי החלטה: שני מפתחות ההגדרות `key-google-calendar-client-id` ו-`key-google-calendar-client-secret` נכתבים כ-`''` בכל התקנה חדשה, נטענים למפת ההגדרות (`googleCalendarClientId` / `googleCalendarClientSecret`) ורשומים ב-`allKeys`. אף קוד לא קורא אותם.

## סיבת השורש
המפתחות נוספו ב-f3b20619a ("סינכרון לוח שנה עם google") יחד עם getters ו-setters שאיש לא קרא להם. ההזדהות משתמשת במזהה לקוח קבוע ובאסימון שנשמר ב-`key-google-calendar-credentials-json`. ב-1791edb17 הוסרו ה-getters וה-setters, אבל הקבועים נשארו: הכתיבה בברירות המחדל, הקריאה ב-`readSettings` והרישום ב-`allKeys`.

## התיקון
- הוסרו שני הקבועים, הכתיבה שלהם ב-`_writeDefaultsToStorage`, הקריאה שלהם במפת ההגדרות והרישום שלהם ב-`allKeys`. סך הכול 16 שורות נמחקו מ-`settings_repository.dart`.
- `key-google-calendar-credentials-json` וכל שאר הגדרות יומן Google נשארו כמו שהם.
- תאימות: ערך ישן שנשאר באחסון של התקנה קודמת ממשיך להיחסם מתוספים, כי מדיניות `settings.read` חוסמת את התחילית `key-google-calendar` ואת המילה `secret`. בבדיקת המדיניות הקבועים הוחלפו במחרוזות המפורשות כדי לשמור על ההגנה. הגיבוי נאסף מתוך ה-Hive box, כך שגיבויים ישנים נטענים כרגיל.
- בבדיקת כיסוי הגיבוי, הדוגמה ל"שאר הגדרות היומן מגובות" עברה מ-ClientId ל-`keyGoogleCalendarSelectedIds`.

## מה עוד פתוח ב-#3512
`enableHtmlLinks`: לפי הסקירה מ-28.11, ערך `false` שנשמר בעבר עדיין נקרא. לכן אין להסיר את המפתח בלי החלטה של המתחזקים: לשמר ערך ישן, או לבצע הגירה מתועדת. כל שאר הסעיפים כבר מוזגו (#5585, #4213), ואת `pageShapeBottomFont` אסור להסיר. לכן כתוב כאן Refs ולא Closes.

Refs #3512

## בדיקות
- בדיקה חדשה `test/settings/engine/orphan_google_calendar_keys_test.dart`. היא נכשלת על dev ועוברת עם התיקון. היא בודקת שהתקנה חדשה לא כותבת את המפתחות ולא טוענת אותם, ושהגדרות היומן האחרות נשארות.
- `flutter test -j 1 test/settings test/plugins/services test/tools/calendar`:
  - בענף: 4145 עברו, 26 דולגו, 2 נכשלו.
  - ב-upstream/dev עם הבדיקה החדשה: 4144 עברו, 26 דולגו, 3 נכשלו.
  - שני הכשלונות המשותפים קיימים גם ב-dev, ואינם קשורים לשינוי. אלה בדיקות הרשאות כתיבה שנכשלות בהרצה כ-root: `personal_books_import_service_test` ו-`orphan_library_service_test`.
- `dart analyze lib test`: נקי. `dart format`: נקי. `ui_lint`: אין הפרות חדשות.
- התנגשויות: `git merge-tree` מול dev נקי, ואין התנגשות חדשה מול 71 ה-PRs הפתוחים. אף PR פתוח לא משתמש במפתחות שהוסרו.

<!-- SUITE -->
