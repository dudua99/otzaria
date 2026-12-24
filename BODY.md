## מה משתנה

`test/design_system/ui_lint_pending_test.dart` מריץ את `tool/ui_lint_cli.dart` כתהליך אמיתי על מאגר זמני, בשלוש בדיקות. כל הרצה של `dart tool/ui_lint_cli.dart` קימפלה את ה-CLI מחדש מהמקור (הוא מייבא את חבילת analyzer), כ-10 שניות כל אחת.
עכשיו ה-`setUpAll` מקמפל את ה-CLI פעם אחת (`dart compile kernel` לתיקייה זמנית), ושלוש הבדיקות מריצות את אותו קובץ כתהליך אמיתי. הקובץ נמחק ב-`tearDownAll`.

הבדיקות עצמן לא השתנו: אותן שלוש הרצות, אותם ארגומנטים, אותה תיקיית עבודה, אותן ציפיות לקוד יציאה ולפלט. כשל בקומפילציה מכשיל את ה-`setUpAll` עם הפלט של הקומפיילר.

הקובץ רץ פעמיים בכל סבב CI: ב-shard של Linux (`flutter test`) ובצעד "UI design tests" של Analyze (`dart test`).

## מדידה

| | לפני | אחרי |
|---|---|---|
| `flutter test` על הקובץ, ראנר ubuntu-latest (חציון 3) | 35.0 שניות | 14.1 שניות |
| `dart test` על הקובץ, ראנר ubuntu-latest (חציון 3) | 27.6 שניות | 7.4 שניות |
| זמן גופי הבדיקות, מקומי (חציון 5, מתוך דוח JSON) | 21.3 שניות | 4.3 שניות |

בסך הכול כ-40 שניות ראנר בכל סבב CI. זה חיסכון קטן (כ-0.4% מסבב של כ-160 דקות ראנר), אבל אין לו מחיר.

שחזור:
```
flutter test --file-reporter json:r.json test/design_system/ui_lint_pending_test.dart
dart test test/design_system/ui_lint_pending_test.dart
```
(לפני: `git checkout upstream/dev -- test/design_system/ui_lint_pending_test.dart`)

שורות ב-lib: 0. בקובץ הבדיקה: ‎+20/-2.

הקובץ הוא קובץ אכיפה של UI Baseline Guard, ולכן ה-PR צריך תווית של מתחזק.

Refs #1692

## בדיקות
- 5 הרצות לפני ו-5 אחרי: אותן 11 בדיקות (לפי השם), כולן עוברות.
- בדיקת מוטציה: כש-`--check` מחזיר תמיד 0, הבדיקה "חריגה חדשה: יציאה 1" נכשלת (`Expected: <1> Actual: <0>`), כלומר הבדיקה עדיין תופסת את השבירה.
- ריצה בראנר אמיתי בפורק: 3 לפני ו-3 אחרי, כולן עברו.
<!-- SUITE -->
