# ביצועים: מסך הקריאה אינו שומר שוב בחזרה מהרקע

## מה היה
`ReadingScreen.didChangeAppLifecycleState` שלח `FlushHistory` ו-`SaveTabs` בכל מעבר ל-`inactive`, ‏`hidden` או `paused` (fd9b73c3b).
- `FlushHistory` לוכד את הטאב הפעיל וכותב את ההיסטוריה.
- `SaveTabs` מקודד את כל הכרטיסיות ל-JSON וכותב אותן.

אף אחד מהם לא בודק אם משהו השתנה.

המנוע עובר תמיד דרך כל המצבים שבדרך. במזעור ושחזור הוא שולח `inactive`, ‏`hidden` ו-`paused`, ובחזרה `hidden` ו-`inactive`. לכן היו 5 שמירות. שתיים מהן באו אחרי שהחלון היה מוסתר, כשלא הייתה שום אפשרות לשנות משהו.

## השינוי
ב-`lib/tabs/reading_screen.dart`, ‏`AppLifecycleListener` שומר רק במעברים למטה: `onInactive`, ‏`onHide` ו-`onPause`. בחזרה מהרקע (`onRestart`, ‏`onShow`) אין שמירה. אין מצב חדש ואין השוואה בקוד שלנו: את המעבר מזהה Flutter. ה-listener נסגר ב-`dispose`.

מעבר לתוכנה אחרת (`inactive` ובחזרה `resumed`) עדיין שומר פעם אחת, כמו קודם. זו ההגנה מסגירה לא צפויה.

## מדידה
מדידה מקומית עם SQLite אמיתי: 200 רשומות היסטוריה, 15 כרטיסיות, 3 הרצות של 25 סבבים.

| | חציון | p90 |
|---|---|---|
| כתיבת ההיסטוריה (`_updateAndSaveHistory`) | 11.9 עד 13.3 ms | 20 עד 21 ms |
| שמירת 15 כרטיסיות (`TabsRepository.saveTabs`) | 2.1 עד 2.3 ms | 2.9 עד 3.2 ms |

| מזעור ושחזור | dev | הענף |
|---|---|---|
| שמירות של היסטוריה ושל כל הכרטיסיות | 5 | 3 |

## בדיקות
- חדש: `test/tabs/reading_screen_lifecycle_save_test.dart`.
  - מזעור ושחזור: נכשלת על dev (Expected 3, Actual 5) ועוברת בענף.
  - מעבר לתוכנה אחרת 3 פעמים נותן 3 שמירות, ב-dev ובענף.
- `flutter test -j 2 test/tabs test/history test/navigation/main_window_selection_keep_test.dart test/navigation/find_ref_selection_keep_test.dart`:
  - בענף: 1,247 עברו, 0 נכשלו.
  - ב-dev: 1,245 עברו, 0 נכשלו (בלי שתי הבדיקות החדשות).
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים ששונו: נקי. `dart tool/ui_lint_cli.dart`: 0 חדשות, ה-baseline לא השתנה.
- בדיקה בלתי תלויה (QA): הבדיקה החדשה נכשלת על dev ‏d568bacbf (במקום 3 שמירות יש 5) ועוברת בענף. בסוויטות הקשורות (test/tabs, ‏test/history, ‏main_window_selection_keep, ‏find_ref_selection_keep, עם `-j 2`) עברו בענף 1,247 ונכשלו 0. על dev עברו 1,246, ונכשלה 1, הבדיקה החדשה.
- בדיקה נוספת של ה-QA (לא נכללה בענף): רצף של 15 מעברים, שכולל יציאה מהרקע ל-detached ואז חזרה ל-resumed. כל ירידה של החלון שומרת, בסך הכול 8 שמירות מתוך 8 ירידות. עלייה לא שומרת.

<!-- SUITE -->
