## מה היה שבור
כשמרחפים על פס הגלילה מופיעה תווית צפה עם המיקום בספר (למשל "בראשית, פרק כא"). התווית נשארה בעיצוב הישן: כתב בהיר על רקע כהה במצב בהיר, והפוך במצב כהה. כל שאר בועות המידע באפליקציה כבר עברו לעיצוב הבהיר: משטח בהיר, מסגרת דקה וכתב כהה.

## הסיבה
התווית נבנתה ב-bf8bd1ecb0 עם צבעים קבועים בקוד (`inverseSurface` / `onInverseSurface`), כמו בועות המידע של אז. ב-04cf9cc78c ("שינוי צבע פופאפים") הועברו בועות המידע ל-`tooltipTheme` בהיר (`surfaceContainerHigh`, מסגרת וצל), אבל התווית לא קראה מה-theme ולכן נשארה בעיצוב הישן.

## התיקון
ב-`ScrollbarTargetLabelController._buildLabel` הקישוט נלקח מ-`Theme.of(context).tooltipTheme.decoration`, והצבע והגופן של הטקסט מ-`tooltipTheme.textStyle`. כך יש מקור אחד לעיצוב, והתווית תישאר מסונכרנת עם בועות המידע.
- גודל הטקסט, המשקל, הריפוד, הרוחב המרבי והמיקום לא השתנו.
- אין צבעים חדשים ואין הגדרה חדשה.
- התיקון חל על כל המקומות שמציגים את התווית: טקסט, PDF, צורת הדף ומפרשים.

Closes #7728

## צילומים מהאפליקציה
הצילומים מבניית Linux אמיתית על Xvfb, עם ספרייה v41, חלון 1280x800 ו-DPR 2. "לפני" הוא upstream/dev 796a8aa69, ו"אחרי" הוא הענף הזה. מחוץ לאזור התווית אין אף פיקסל שונה.

![תווית המיקום בפס הגלילה, בהיר: לפני משמאל, אחרי מימין](https://raw.githubusercontent.com/dudua99/otzaria/b67945757fc47c229fd3eccc40009b8acb4dc267/label_before_left_after_right_1_light.png)
![תווית המיקום בפס הגלילה, כהה: לפני משמאל, אחרי מימין](https://raw.githubusercontent.com/dudua99/otzaria/b67945757fc47c229fd3eccc40009b8acb4dc267/label_before_left_after_right_2_dark.png)

<details><summary>חלון מלא</summary>

![לפני, בהיר](https://raw.githubusercontent.com/dudua99/otzaria/b67945757fc47c229fd3eccc40009b8acb4dc267/before_1_light.png)
![אחרי, בהיר](https://raw.githubusercontent.com/dudua99/otzaria/b67945757fc47c229fd3eccc40009b8acb4dc267/after_1_light.png)
![לפני, כהה](https://raw.githubusercontent.com/dudua99/otzaria/b67945757fc47c229fd3eccc40009b8acb4dc267/before_2_dark.png)
![אחרי, כהה](https://raw.githubusercontent.com/dudua99/otzaria/b67945757fc47c229fd3eccc40009b8acb4dc267/after_2_dark.png)
</details>

## בדיקות
- בדיקה חדשה: `test/widgets/feedback/scrollbar_target_label_test.dart`, 2 בדיקות (בהיר וכהה). התווית מקבלת את הקישוט ואת צבע הטקסט של `tooltipTheme`. על upstream/dev שתיהן נכשלות, ובענף שתיהן עוברות.
- בדיקות קשורות (`flutter test -j 1`, 16 קבצים: התווית, סרגלי הגלילה של הטקסט, ה-PDF, ההערות והמפרשים, ובדיקות ה-theme ובועות המידע):
  - ענף: 205 עוברות, 0 נכשלות.
  - בסיס: 203 עוברות, 2 נכשלות (הבדיקה החדשה).
- `dart analyze` ו-`dart format` נקיים, `ui_lint --check` תקין (0 חדשות).

<!-- SUITE -->
