## מה היה שבור
במצב "מצומצם" (צפיפות ממשק) שורות הכותרות בעץ הניווט של הספר (לשונית "ניווט": תוכן העניינים בספר טקסט, עץ המבנים החלופי ומתאר ה-PDF) נשארו בגובה הרגיל: 48 פיקסלים לכותרת עם תתי-כותרות ו-42 לכותרת בלי, בעוד שאר החלוניות מצטמצמות.

## הסיבה
`NavTreeTile` (lib/widgets/lists/nav_tree_tile.dart) נבנה עם ריווח אנכי קבוע של 8 מאז שנוצר (1c98decff), ואינו קורא את `AppDensity`. הצמצום של #4787 (ee5e321dd0) ושל #6023 (93d6f706e5) לא כיסה את העץ הזה. זו לא נסיגה: השורה מעולם לא התחשבה בצפיפות.

## התיקון
- `NavTreeTile.heading` מסומן כשורה שמתחשבת בצפיפות (`followsDensity`).
- במצומצם הריווח האנכי יורד צעד בסולם הריווח (8 ל-4), כמו ב-#6023.
- גובה השורה לא יורד מיעד הלחיצה של הפלטפורמה (`AppDensity.minTapTarget`: 40 בדסקטופ, 48 במגע), ולא עולה מעל השורה הרגילה הנמוכה (42).
- התוצאה בדסקטופ: כל שורות הכותרת 40 (במקום 48 ו-42). במגע: כותרת עם תתי-כותרות 48 (במקום 56), כותרת בלי תתי-כותרות נשארת 42.
- במצב רגיל אין שום שינוי. שורות קטגוריה וספר (`NavTreeTile.category` ו-`NavTreeTile.book`: עץ החיפוש, הערות אישיות, שמור וזכור, תצוגת קטגוריה בספרייה) לא משתנות.

משתמשי `NavTreeTile.heading` שמשתנים: `toc_navigator_screen.dart` (תוכן העניינים), `alt_toc_sidebar_view.dart` (עץ המבנים החלופי ותוצאות החיפוש בו), `pdf_outlines_screen.dart` (מתאר PDF).

Refs #7855
החלק השני של הבקשה (הבחנה ברורה יותר בין רמות הכותרות) הוא החלטת עיצוב, ונשאר ל-@Nathaniel-260.

## צילומים מהאפליקציה
בנייה אמיתית ל-Linux (debug) על Xvfb, ספרייה v41, הספר "דור המלקטים - מידות" מהדיווח, חלון 1600x1000. לפני = dev f4a5074dc, אחרי = הענף על אותו dev.

מצב מצומצם, לפני | אחרי:

![השוואה במצב מצומצם](https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/compare_2_compact.png)

| | לפני | אחרי |
|---|---|---|
| רגיל | ![לפני, רגיל](https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/before_1_regular.png) | ![אחרי, רגיל](https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/after_1_regular.png) |
| מצומצם | ![לפני, מצומצם](https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/before_2_compact.png) | ![אחרי, מצומצם](https://raw.githubusercontent.com/dudua99/otzaria/ad5d55cf0da2ff6ba91c942a328aa0b08771dcdc/after_2_compact.png) |

לפי עץ הווידג'טים בזמן הצילום: לפני, במצומצם, 48/42 (כמו ברגיל). אחרי, במצומצם, כל השורות 40, ו-19 שורות נכנסות במקום 18. במצב רגיל הגבהים זהים לפני ואחרי.

## בדיקות
- בדיקה חדשה `test/widgets/lists/nav_tree_tile_compact_density_test.dart` (5 מקרים: דסקטופ ומגע, עם ובלי תתי-כותרות, ושורת קטגוריה). על dev: 3 נכשלים (השורה לא מצטמצמת), 2 עוברים (שורת עלה במגע ושורת קטגוריה, שלא אמורות להשתנות). על הענף: 5/5 עוברים.
- כל קובצי הבדיקה שמשתמשים ב-NavTreeTile, בתוכן העניינים, בעץ המבנים החלופי ובמתאר ה-PDF (53 קבצים, `flutter test -j 1`):
  - הענף: 685 עברו, 2 דולגו, 1 נכשל.
  - dev: 680 עברו, 2 דולגו, 1 נכשל.
  - הכישלון זהה בשניהם: טעינת `test/support/issue6457_isolated_capture.dart`, שהוא קובץ עזר ולא בדיקה.
- `dart analyze` ו-`dart format --set-exit-if-changed` על הקבצים שנגעתי בהם: נקי. `dart tool/ui_lint_cli.dart`: אין הפרות חדשות, וה-baseline לא השתנה.

<!-- SUITE -->
