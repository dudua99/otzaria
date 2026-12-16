## מה היה שבור

בלוח השנה, לחיצה על "מעבר לתאריך" החליפה את כל קבוצת התאריך בסרגל (היום, מעבר לתאריך, הקודם, התאריך, הבא) בשדה הקלדה רחב. הכפתורים נעלמו, והסרגל "קפץ". בתצוגה צרה גם גובה הסרגל גדל ב-8 פיקסלים. המדווח ביקש שהסרגל יישאר כמו שהוא, ושרק במקום שבו כתוב התאריך תיפתח תיבת הקלדה.

## הסיבה

ב-`CalendarTopBar.build`, כש-`isJumpToDateSearchOpen` פעיל, `dateNavGroup` הוחלף כולו ב-`_buildInlineSearchField` ברוחב `dateAreaWidth + 2*gap + 64`. ההחלפה נכנסה ב-99c549a90 ("עיצוב סרגל עליון בלוח שנה"). ב-#479 נשאלה שאלה דומה, אבל התשובה שם עסקה בלחיצה כפולה ולא בהעלמת הכפתורים.

## התיקון

- השורה זהה בשני המצבים. כשהחיפוש פתוח רק משבצת התאריך מתחלפת בשדה. התאריך נשאר בעץ בלי להיראות (`Visibility` עם `maintainSize`) וקובע את רוחב המשבצת, ולכן הכפתורים לא זזים בכלל.
- השדה צר (`slim: true`) תמיד. בגובה 48 (צפיפות רגילה) השורה הייתה גבוהה ממה שמרכז הסרגל מכיל, וה-`FittedBox` של הסרגל היה מכווץ את כל השורה, כולל הכפתורים. בשדה הישן זה קרה לשדה עצמו (48 כווץ לכ-40), כך שבפועל הגובה והגופן כמעט לא השתנו.
- המשבצת בגובה השדה, כדי שגם הקצה העליון והתחתון של השדה יקבלו לחיצות.
- "היום", "הקודם", "הבא" והחלפת התצוגה ממשיכים לסגור את החיפוש לפני הפעולה (`_withClose`). כפתור "מעבר לתאריך" ממשיך להפוך ל-X של סגירה. Escape, Ctrl+F וחץ למטה אל הפופאפ לא השתנו. הפופאפ ממשיך להיפתח מתחת לשדה.
- אין הגדרה חדשה.

## להחלטת המתחזקים

- זו הצעה לפי בקשת המדווח, ו-Nathaniel-260 מחליט על העיצוב. אם מעדיפים את ההתנהגות הקודמת, אפשר לוותר על ה-PR.
- השדה צר יותר מהקודם, כי הוא תופס רק את משבצת התאריך ולא גם את מקום החיצים (בחודש, בחלון רחב: 294 פיקסלים במקום 356). הרמז (התאריך הנוכחי) נכנס בו במלואו.

Closes #7559

## בדיקות

- בדיקה חדשה `test/tools/calendar/widgets/calendar_jump_keep_bar_test.dart`: לכל תצוגה (חודש, שבוע, יום) ולכל רוחב (1600, 1100, 700, 420), בפלטפורמות שולחן העבודה (Linux, macOS, Windows), המלבנים של "היום", "מעבר לתאריך", "הקודם" ו"הבא" זהים לפני ואחרי פתיחת השדה (מיקום וגודל). השדה נמצא בין "הקודם" ל"הבא", כל גובהו מקבל לחיצות, והפופאפ מתחתיו. עוד שתי בדיקות: "הקודם" כשהשדה פתוח סוגר אותו ומזיז את התקופה, ו-Escape בשדה סוגר.
  - על upstream/dev ‏74bcc5186: עברה 1, נכשלו 37.
  - על הענף: 38 עברו.
  - על הקומיט הראשון של התיקון בלי `slim: true` (שדה בגובה 48) הבדיקה נכשלת בשולחן העבודה בגלל הכיווץ. כך נמצא הכיווץ בצילומים, והבדיקה תופסת אותו עכשיו.
- בדיקות קשורות (63 קבצים: כל `test/tools/calendar`, ‏`personal_tools_responsive_test` ו-`test_shards_test`), `flutter test -j 1`, Flutter 3.50.1:
  - ענף: 902 עברו, 12 דולגו, 0 נכשלו.
  - בסיס upstream/dev ‏74bcc5186: ‏864 עברו, 12 דולגו, 0 נכשלו. ההפרש של 38 הוא הבדיקות החדשות.
- `dart analyze` ו-`dart format --set-exit-if-changed` על שני הקבצים: נקי. `dart tool/ui_lint_cli.dart`: פלט זהה לבסיס, 0 חדשות.

<!-- SUITE -->

## צילומים מהאפליקציה

האפליקציה האמיתית ב-Linux ‏(Xvfb, ממשק בעברית, DPR 1), ספרייה v41. לשונית "לוח שנה", 17 בדצמבר 2026.
לפני = upstream/dev ‏74bcc5186. אחרי = שני הקומיטים של הענף על אותו dev.
בכל תמונה, מלמעלה למטה: לפני–סגור, לפני–פתוח, אחרי–סגור, אחרי–פתוח.

| | לפני | אחרי |
|---|---|---|
| הכפתורים כשהשדה פתוח | נעלמים | באותו מקום ובאותו גודל (נמדד מהעץ, בשלושת המצבים) |
| גובה הסרגל בתצוגה צרה | 108 → 116 | 108 → 108 |

חודש, חלון 1600:

![חודש רחב](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/compare_month_wide.png)

שבוע, חלון 1600:

![שבוע רחב](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/compare_week_wide.png)

חודש, חלון 760 (פריסה דו-שורתית):

![חודש צר](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/compare_month_narrow.png)

<details><summary>חלון מלא, כולל הפופאפ</summary>

לפני, חודש:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/before_month_wide_open.png)

אחרי, חודש:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/after_month_wide_open.png)

לפני, שבוע:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/before_week_wide_open.png)

אחרי, שבוע:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/after_week_wide_open.png)

לפני, חלון צר:
![לפני](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/before_month_narrow_open.png)

אחרי, חלון צר:
![אחרי](https://raw.githubusercontent.com/dudua99/otzaria/qa-shots/7559-real/after_month_narrow_open.png)

</details>
