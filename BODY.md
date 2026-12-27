## test/installer/ — בדיקות שנוספו עם מנוע החיפוש החדש (#8213)

## מה השתנה
`test/installer/installer_scripts_test.dart`: בדיקה אחת חוזקה (שתי שורות נוספו, אחת שונתה). לא הוסרה אף בדיקה ולא שונה קוד ב-lib או בסקריפטי ההתקנה.

מה נבדק: כל הבדיקות ש-#8213 הוסיף או שינה ב-test/installer, test/release ו-test/support (installer_scripts_test — 3 קבוצות חדשות, release_packaging_test, semantic_release_components_test — 2 בדיקות חדשות, release_draft_workflow_test, ועזרי הבדיקות החדשים seforim_test_library / small_seforim_library / seforim_prime_engine). כל השאר נשארו כמו שהם.

| # | קומיט | בדיקה (קובץ:שורה, שם) | הקוד הנבדק — מי משתמש בו היום | למה היא לא בודקת כיום | בדיקה מקבילה | פעולה (+ מוטציה לחיזוק) |
|---|---|---|---|---|---|---|
| 1 | 0caefb689 | `test/installer/installer_scripts_test.dart:1711` ‏<script>: נמחק בשדרוג, רק אחרי שהקבצים החדשים הותקנו (רצה על otzaria.iss ועל otzaria_full.iss) | `CurStepChanged` בשני סקריפטי ההתקנה (‏`installer/otzaria.iss:2046`, `installer/otzaria_full.iss:1772`) — מוחק את `search_engine.dll` של המנוע הקודם בשדרוג | הבדיקה השוותה את מקום המחיקה ל-`indexOf` של תנאי `ssPostInstall` בלי לוודא שהתנאי קיים. אם התנאי משתנה (למשל ל-`ssInstall`), `indexOf` מחזיר ‎-1, כל מחיקה נחשבת "אחריו", והבדיקה עוברת — בדיוק המצב שהבדיקה באה למנוע (מחיקה לפני ההתקנה משאירה התקנה שבוטלה בלי חיפוש) | אין (בדיקת `InstallDelete` באותה בדיקה מכסה רק את מקטע המחיקה המוקדמת) | חוזקה: התנאי חייב להימצא בשגרה, והמחיקה אחריו. מוטציה: `if CurStep = ssInstall then` במקום `ssPostInstall` ב-otzaria.iss:2046, או `if CurStep <> ssInstall then` ב-otzaria_full.iss:1772 — הבדיקה הישנה וכל installer_scripts_test עוברות (249/249), החדשה נכשלת |

## בדיקות
- `test/installer` (כל הקבצים): בסיס e34af2750 — 450 עברו / 130 דולגו / 3 נכשלו; הענף — 450 / 130 / 3. שלושת הכישלונות זהים בשניהם (`release_packaging_test.dart`: "אינדקס מאוחסן מותקן…", "ארכיון מפוצל נבנה מחדש…", "משבצת ה-candidate…") — `zstd: command not found` במכונה שבה רצו הבדיקות. לא קשור לשינוי.
- כיסוי (`--coverage test/installer`): ‏637 שורות ב-lib בבסיס ו-637 בענף.
- `dart analyze` — No issues found; `dart format --output=none --set-exit-if-changed` — ללא שינוי.
- `git diff --stat e34af2750...HEAD`: קובץ אחד תחת test/ ‏(+3 −1).

<!-- SUITE -->
