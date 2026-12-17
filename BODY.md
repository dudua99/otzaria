## מה היה שבור

בתוצאות האיתור בספרייה, מדף רשמי (למשל "שולחן ערוך", "שולחן ערוך הרב", "באר היטב") מוצג במשבצת מצומצמת מעל הספרים. במשבצת הזו השם והנתיב עמדו באותה שורה, וכל אחד מהם קיבל רק כחצי מרוחב המשבצת. לכן גם שם קצר נחתך ב-"...".
באפליקציה האמיתית (ספרייה v41, חלון ברוחב 900) נחתכו "שולחן ערוך" וגם "שולחן ערוך הרב". הנתיב "הלכה, שולחן ערוך, מפרשים" של "באר היטב" נחתך גם ברוחב 1600.

Bshlomecha ב-#6893:
> אין לקטוע שמות ספרים [לא מועיל '...']

> שורת הנתיב צריכה לרדת להיות שורה שניה, כמו בספרים - בשורת המחבר.

## הסיבה

המשבצת המצומצמת נוספה ב-80a35c9eb (#2691, "מדפים רשמיים לפני הספרים ובמשבצת מצומצמת בתוצאות האיתור"). ב-`CategoryGridItem._buildCompact` השם היה `Flexible` והנתיב `Expanded` באותו `Row`, ולכן הרוחב התחלק ביניהם.

## התיקון

- `lib/library/view/grid_items.dart`, `CategoryGridItem._buildCompact`: השם בשורה הראשונה ברוחב מלא. הנתיב בשורה שנייה מתחתיו, בסגנון של שורת המחבר והנתיב בכרטיס ספר (`bodySmall` בצבע `secondary`). כפתור המידע נשאר במקומו.
- גובה פס המדפים (`MyGridView`, `_compactCategoryCardHeight`) מחושב עכשיו לשורת שם ועוד שורת נתיב.
- שם שגם ברוחב מלא לא נכנס בשורה אחת (תא צר מאוד או טקסט מוגדל) עובר לשורה שנייה ולא נחתך. הרשת מודדת את שמות המדפים לפי רוחב התא, ומגביהה את הפס רק כשאחד השמות צריך שתי שורות. לשם כך הדגל `compactLeadingCategories` הוחלף ברשימה `compactLeadingTitles`. יש לו שימוש אחד בלבד, ב-`library_browser.dart`.
- לא נוספה הגדרה.

מה קורה בכל רוחב (נמדד באפליקציה האמיתית, מידת טקסט 100%):
- **1600**: המשבצת נשארת בגובה 54 פיקסלים, כמו קודם (שליש מכרטיס ספר). השם בשורה אחת, והנתיב המלא מתחתיו בלי חיתוך.
- **900**: המשבצת עולה מ-37 ל-48 פיקסלים, כי יש בה עכשיו שתי שורות. השם והנתיב לא נחתכים.
- **תא צר או טקסט מוגדל** (בבדיקה: 1200 ב-200%): שם ארוך כמו "באר היטב (על התורה)" יורד לשורת שם שנייה. גובה הפס גדל רק במקרה הזה.
- נתיב ארוך מאוד שלא נכנס ברוחב המשבצת עדיין מקוצר ב-"..." (עם tooltip), כמו שורת הנתיב בכרטיס ספר.

כרטיסי הספרים, שורות הרשימה ותיקיות אישיות לא שונו. בכולם הנתיב כבר היה בשורה נפרדת.

## צילומים מהאפליקציה

בניית Linux אמיתית על Xvfb, ספרייה v41, DPR 1. למעלה: לפני (dev). קו אדום. למטה: אחרי.

איתור "שולחן ערוך", חלון 900:
![900 בהיר](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_shulchan_light_900.png)
![900 כהה](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_shulchan_dark_900.png)

איתור "שולחן ערוך", חלון 1600:
![1600 בהיר](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_shulchan_light_1600.png)
![1600 כהה](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_shulchan_dark_1600.png)

איתור "באר היטב":
![900 בהיר](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_beer_light_900.png)
![900 כהה](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_beer_dark_900.png)
![1600 בהיר](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_beer_light_1600.png)
![1600 כהה](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/compare_beer_dark_1600.png)

חלונות מלאים: [לפני 900](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/before_shulchan_light_900.png) · [אחרי 900](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/after_shulchan_light_900.png) · [לפני 1600](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/before_shulchan_light_1600.png) · [אחרי 1600](https://raw.githubusercontent.com/dudua99/otzaria/0888a7aa78c062b1c6b679be743fcd96ffb3c202/after_shulchan_light_1600.png)

## בדיקות

- בדיקה חדשה ב-`test/library/view/library_search_results_grid_test.dart`: "שם המדף ברוחב מלא והנתיב מתחתיו", ברוחב 1200 בהגדלה 1.0 ו-2.0 וברוחב 411. היא נכשלת על dev בשלושת המקרים: השם נחתך ב-1200, והנתיב לצד השם ולא מתחתיו ב-411. על הענף היא עוברת.
- בדיקת #2691 "גובה המשבצת כשליש מכרטיס ספר" עודכנה: עכשיו נבדק שהמשבצת לפחות שליש מכרטיס ספר ולא יותר מחצי. בטלפון רצפת שתי השורות מגביהה אותה.
- 59 קבצים קשורים (`test/library/view` וכל מי שמייבא את `grid_items.dart` / `library_browser.dart`), `flutter test -j 1`:
  - ענף: 1218 עברו, 1 דולגה, 0 נכשלו.
  - dev (9497f8c61): 1215 עברו, 1 דולגה, 0 נכשלו. ההפרש הוא שלוש הבדיקות החדשות.
- `flutter analyze` על כל הפרויקט נקי. `dart format` נקי. `ui_lint --check` תקין, ה-baseline לא השתנה.

<!-- SUITE -->

Refs #6893
