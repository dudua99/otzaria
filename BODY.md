## מה היה שבור

בלוח השנה, בחלונית זמני היום, בכרטיסים עם שני זמנים זה לצד זה (עלות השחר 72/90 דק', סוף זמן ק"ש מג"א/גר"א, סוף זמן תפילה), ספרות השעה לא ישבו על אותו ציר עם הכותרת המשנית שמעליהן. הן היו מוזזות שמאלה.

## הסיבה

לכל שעה יש בסוף סימן שניות: נקודה (`.`) לשניות 0–29 ונקודתיים (`:`) לשניות 30–59. הסימן נוסף ב-9eac33c22 והוא חלק ממחרוזת השעה. ב-`_timeText` ה-`FittedBox` ממרכז את כל המחרוזת, כלומר "05:15." כולל הסימן. לכן הספרות עצמן זזות שמאלה בחצי רוחב הסימן.
בעיצוב הכרטיסים (589e3f452) הכותרת המשנית ממורכזת לבדה, ובצד הפעמון נשמר מקום שווה משני הצדדים. כך הכותרת יושבת במרכז והספרות לא.

הפעמון לא גורם להזזה: המקום שלו שמור באופן סימטרי. גם הסימן עצמו תקין, ונשאר כמו שהוא.

## התיקון

ב-`_timeText` (`lib/tools/calendar/widgets/calendar_times_panel.dart`), כשהשעה מסתיימת בסימן שניות, נוסף עותק שקוף שלו בצד השני של השעה. כך הספרות HH:MM יושבות בדיוק במרכז, מתחת לכותרת המשנית.
- הקורא הקולי מקבל את השעה בלי העותק (`semanticsLabel`).
- התיקון חל על כל כרטיסי הזמנים, הכפולים והבודדים, כי כולם עוברים דרך `_timeText`.
- בשעון 12 שעות הסימן לא בסוף ("5:15. AM"), ולכן שם לא שיניתי דבר.
- האיזון חל רק כשכל הטקסט הוא שעה. תווית לילה עברית של קידוש לבנה ("ליל שני ה' לחודש 20:15.") מסתיימת גם היא בשעה, אבל שם עותק שקוף היה מזיז את כל התווית מהמרכז, ולכן היא נשארת כמו שהיא.
- לא נוספה הגדרה.

## צילומים מהאפליקציה

הצילומים מהאפליקציה האמיתית: בניית Linux על Xvfb, ספרייה v41, ממשק בעברית, DPR 1. לפני = upstream/dev e9d50c3de, אחרי = אותו dev עם קומיט התיקון.
ההפרש בפועל הוא כ-2.3 פיקסלים, ולכן קשה לראות אותו בעין בגודל מלא. המדידה מהאפליקציה עצמה, בגופנים האמיתיים, היא ההוכחה: המרחק בין מרכז הספרות למרכז הכותרת המשנית.

| מצב | לפני | אחרי |
|---|---|---|
| בהיר, 1600, 1280 ו-560 פיקסלים | ‎-2.33 עד ‎-2.35 | 0.02 עד 0.04 |
| כהה, אותם רוחבים | ‎-2.33 עד ‎-2.35 | 0.02 עד 0.04 |

בבהיר, החלונית בלבד (לפני מימין, אחרי משמאל):
![חלונית זמני היום, בהיר: לפני מימין, אחרי משמאל](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/compare_light_wide_before_after.png)

בכהה, החלונית בלבד (לפני מימין, אחרי משמאל):
![חלונית זמני היום, כהה: לפני מימין, אחרי משמאל](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/compare_dark_wide_before_after.png)

הקישורים לכל החלונות המלאים:
- לפני: [בהיר רחב](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/before_light_wide.png) · [בהיר 1280](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/before_light_narrow.png) · [בהיר 560](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/before_light_mobile.png) · [כהה רחב](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/before_dark_wide.png) · [כהה 1280](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/before_dark_narrow.png) · [כהה 560](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/before_dark_mobile.png)
- אחרי: [בהיר רחב](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/after_light_wide.png) · [בהיר 1280](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/after_light_narrow.png) · [בהיר 560](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/after_light_mobile.png) · [כהה רחב](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/after_dark_wide.png) · [כהה 1280](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/after_dark_narrow.png) · [כהה 560](https://raw.githubusercontent.com/dudua99/otzaria/9b23891893d48e35ee56a192db80d2ff194c6da7/after_dark_mobile.png)

## בדיקות

- בדיקה חדשה, `test/tools/calendar/widgets/calendar_zman_time_centered_test.dart`: מודדת את מרכז ספרות השעה מול מרכז הכותרת המשנית בכרטיס עלות השחר, ברוחבים 300, 420 ו-640.
  - על upstream/dev: 3 מתוך 3 נכשלות (הפרש של 8 פיקסלים בגופן הבדיקות).
  - אחרי התיקון: 3 מתוך 3 עוברות.
  - בדיקה רביעית באותו קובץ: תווית לילה עברית (קידוש לבנה) נשארת בלי עותק שקוף. עוברת ב-dev ובענף.
- `flutter test -j 1 test/tools/calendar test/design_system/responsive/personal_tools_responsive_test.dart test/ci/test_shards_test.dart`:
  - בענף: 906 עברו, 0 נכשלו, 12 דולגו.
  - ב-upstream/dev (bee86f422): 902 עברו, 0 נכשלו, 12 דולגו. ההפרש הוא ארבע הבדיקות החדשות.
- `dart analyze` ו-`dart format` על הקבצים ששונו: נקי. `ui_lint --check`: אין הפרות חדשות.

<!-- SUITE -->

Refs #7657
